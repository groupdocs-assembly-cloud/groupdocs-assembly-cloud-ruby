#
# --------------------------------------------------------------------------------------------------------------------
# <copyright company="Aspose Pty Ltd" file="test_storage_api.rb">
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

  require_relative './../test_context'
  require_relative './../test_file'

  class TestStorageApi < TestContext

    def test_get_disc_usage
      response = @storage_api.get_disc_usage(GetDiscUsageRequest.new)

      assert_operator response.total_size, :>, response.used_size
    end

    def test_storage_exists
      response = @storage_api.storage_exists(StorageExistsRequest.new("no-such-storage"))

      assert_equal false, response.exists
    end

    def test_get_file_versions
      response = @storage_api.get_file_versions(GetFileVersionsRequest.new(TestFile.table_template.path))

      latest = response.value.select { |v| v.is_latest }
      assert_equal 1, latest.length
      assert_equal TestFile.table_template.file_name, latest[0].name
    end

    def test_object_exists
      response = @storage_api.object_exists(ObjectExistsRequest.new(TestFile.table_template.path))

      assert_equal true, response.exists
      assert_equal false, response.is_folder
    end

  end
end
