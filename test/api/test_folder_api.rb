#
# --------------------------------------------------------------------------------------------------------------------
# <copyright company="Aspose Pty Ltd" file="test_folder_api.rb">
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

  class TestFolderApi < TestContext

    def test_create_copy_move_delete_folder
      folder = OUT_FOLDER + "/folder"
      copy = OUT_FOLDER + "/folder-copy"
      moved = OUT_FOLDER + "/folder-moved"

      # Create folder
      @folder_api.create_folder(CreateFolderRequest.new(folder))
      assert exists?(folder)
      @file_api.copy_file(CopyFileRequest.new(TestFile.table_data.path, folder + "/data.json"))

      # Copy and move folder
      @folder_api.copy_folder(CopyFolderRequest.new(folder, copy))
      @folder_api.move_folder(MoveFolderRequest.new(copy, moved))
      files = @folder_api.get_files_list(GetFilesListRequest.new(moved))
      assert_equal ["data.json"], files.value.map(&:name)
      refute exists?(copy + "/data.json")

      # Delete folder
      @folder_api.delete_folder(DeleteFolderRequest.new(moved, nil, true))
      refute exists?(moved + "/data.json")
    end

  end
end
