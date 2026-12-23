#
# --------------------------------------------------------------------------------------------------------------------
# <copyright company="Aspose Pty Ltd" file="test_configuration.rb">
#    Copyright (c) Aspose Pty Ltd
# </copyright>
# <summary>
#   Permission is hereby granted, free of charge, to any person obtaining a copy
#  of this software and associated documentation files (the "Software"), to deal
#  in the Software without restriction, including without limitation the rights
#  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
#  copies of the Software, and to permit persons to whom the Software is
#  furnished to do so, subject to the following conditions:
#
#  The above copyright notice and this permission notice shall be included in all
#  copies or substantial portions of the Software.
#
#  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
#  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
#  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
#  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
#  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
#  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
#  SOFTWARE.
# </summary>
# --------------------------------------------------------------------------------------------------------------------
#

module GroupDocsAssemblyCloud

  require "minitest/autorun"

  require_relative './../lib/groupdocs_assembly_cloud'

  # Checks default settings of the SDK (no cloud connection required)
  class TestConfiguration < Minitest::Test

    def test_default_api_base_url
      config = Configuration.new("app_sid", "app_key")

      assert_equal "https://api.groupdocs.cloud", config.api_base_url
      assert_equal "/v1.0", config.api_version
    end

    def test_default_url_of_the_request
      config = Configuration.new("app_sid", "app_key")

      assert_equal "https://api.groupdocs.cloud/v1.0/assembly/formats", ApiClient.new(config).build_request_url("/assembly/formats")
    end

    def test_credentials_are_kept
      config = Configuration.new("app_sid", "app_key")

      assert_equal "app_sid", config.app_sid
      assert_equal "app_key", config.app_key
    end

  end
end
