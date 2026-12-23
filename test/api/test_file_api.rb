#
# --------------------------------------------------------------------------------------------------------------------
# <copyright company="Aspose Pty Ltd" file="test_file_api.rb">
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

  class TestFileApi < TestContext

    def test_upload_download_delete_file
      content = File.binread(local_path(TestFile.table_template))
      ["plain.odt", "name with spaces #1 & 100% \u0141ukasz.odt"].each do |file_name|
        path = OUT_FOLDER + "/files/" + file_name

        # Upload file
        result = @file_api.upload_file(UploadFileRequest.new(path, File.open(local_path(TestFile.table_template), "rb")))
        assert_equal [file_name], result.uploaded

        # Download file
        downloaded = @file_api.download_file(DownloadFileRequest.new(path))
        assert_equal content, read_result(downloaded)

        # Delete file
        @file_api.delete_file(DeleteFileRequest.new(path))
        refute exists?(path)
      end
    end

    def test_copy_move_file
      copy_path = OUT_FOLDER + "/copy/copied.odt"
      move_path = OUT_FOLDER + "/copy/moved.odt"

      # Copy file
      @file_api.copy_file(CopyFileRequest.new(TestFile.table_template.path, copy_path))
      assert exists?(copy_path)

      # Move file
      @file_api.move_file(MoveFileRequest.new(copy_path, move_path))
      assert exists?(move_path)
      refute exists?(copy_path)
    end

    def test_download_missing_file
      error = assert_raises ApiClientError do
        @file_api.download_file(DownloadFileRequest.new(TestFile.not_exist.path))
      end

      assert_equal 404, error.code
    end

  end
end
