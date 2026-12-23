#
# --------------------------------------------------------------------------------------------------------------------
# <copyright company="Aspose Pty Ltd" file="test_context.rb">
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
    require_relative './test_settings'
    require_relative './test_file'

    class TestContext < Minitest::Test

      include Minitest::Assertions

      OUT_FOLDER = TestFile::ROOT_FOLDER + "output"

      @@test_files_uploaded ||= false

      def setup
        config = Configuration.new(TestSettings::APP_SID, TestSettings::APP_KEY)
        config.api_base_url = TestSettings::API_BASE_URL
        #config.debugging = true

        @assemble_api = AssembleApi.from_config(config)
        @info_api = InfoApi.from_config(config)
        @storage_api = StorageApi.from_config(config)
        @folder_api = FolderApi.from_config(config)
        @file_api = FileApi.from_config(config)

        upload_test_files()
      end

      def teardown
        remove_folder_in_storage OUT_FOLDER
      end

      def remove_folder_in_storage(folder)
        request = DeleteFolderRequest.new(folder, nil, true)
        @folder_api.delete_folder request
      end

      # Resolves test files relative to this file, so tests do not depend on the working directory
      def get_test_path
        File.join(__dir__, "test_files") + "/"
      end

      def local_path(test_file)
        get_test_path() + test_file.file_name
      end

      def read_test_file_text(test_file)
        File.read(local_path(test_file), encoding: "UTF-8")
      end

      # Creates a local file with the given name and content, returns it opened for reading
      def create_temp_file(file_name, text)
        path = File.join(Dir.mktmpdir, file_name)
        File.write(path, text, encoding: "UTF-8")
        File.open(path, "rb")
      end

      # Reads the file the API returned (the response of the API is saved to a temporary file)
      def read_result(file)
        File.binread(file.path)
      end

      def read_result_text(file)
        read_result(file).force_encoding("UTF-8")
      end

      def exists?(path)
        @storage_api.object_exists(ObjectExistsRequest.new(path)).exists == true
      end

      def upload_test_files
        unless @@test_files_uploaded then
          TestFile.test_files_list.each do |test_file|
            exist_request = ObjectExistsRequest.new(test_file.path)
            exist_response = @storage_api.object_exists(exist_request)
            if !exist_response.exists then
              @storage_api.config.logger.debug "Uploading: " + test_file.path
              file = File.open(local_path(test_file), "rb")
              upload_request = UploadFileRequest.new test_file.path, file
              @file_api.upload_file(upload_request)
            end
          end
          @@test_files_uploaded = true
        end
      end

    end
end
