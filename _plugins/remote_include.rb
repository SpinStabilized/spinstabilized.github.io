# frozen_string_literal: true

# remote_include: pull a remote text file (such as a project README) into a
# page at build time.
#
#   {% remote_include https://raw.githubusercontent.com/user/repo/main/README.md %}
#
# The argument can also be the name of a Liquid variable that holds the URL.
#
# Replaces the unmaintained jekyll-remote-include gem. Unlike that gem, this
# version stops the build when the download fails, instead of quietly putting
# an error page (like "404: Not Found") into the site.

require "net/http"
require "uri"

module Jekyll
  class RemoteIncludeTag < Liquid::Tag
    MAX_REDIRECTS = 3
    @cache = {}

    class << self
      attr_reader :cache
    end

    def initialize(tag_name, markup, tokens)
      super
      @markup = markup.strip
    end

    def render(context)
      url = @markup.start_with?("http") ? @markup : context[@markup].to_s.strip
      raise Errors::FatalException, "remote_include: no URL given (#{@markup.inspect})" if url.empty?

      self.class.cache[url] ||= fetch(url)
    end

    private

    def fetch(url, redirects_left = MAX_REDIRECTS)
      uri = URI.parse(url)
      response = Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https",
                                 open_timeout: 10, read_timeout: 20) do |http|
        http.get(uri.request_uri)
      end

      case response
      when Net::HTTPSuccess
        response.body.force_encoding(Encoding::UTF_8)
      when Net::HTTPRedirection
        raise Errors::FatalException, "remote_include: too many redirects for #{url}" if redirects_left.zero?

        fetch(URI.join(url, response["location"]).to_s, redirects_left - 1)
      else
        raise Errors::FatalException, "remote_include: #{url} returned HTTP #{response.code}"
      end
    rescue SocketError, Timeout::Error, SystemCallError, OpenSSL::SSL::SSLError => e
      raise Errors::FatalException, "remote_include: could not fetch #{url} (#{e.class}: #{e.message})"
    end
  end
end

Liquid::Template.register_tag("remote_include", Jekyll::RemoteIncludeTag)
