#
# --------------------------------------------------------------------------------------------------------------------
# <copyright company="Aspose Pty Ltd" file="test_file.rb">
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
    class TestFile
        ROOT_FOLDER = "assembly-sdk-tests/"

        attr_accessor :file_name;
        attr_accessor :folder;

        def path
            folder + file_name
        end

        def self.table_template
            f = TestFile.new
            f.file_name = "TableFeatures.odt"
            f.folder = ROOT_FOLDER
            f
        end

        def self.table_data
            f = TestFile.new
            f.file_name = "TableData.json"
            f.folder = ROOT_FOLDER
            f
        end

        def self.not_exist
            f = TestFile.new
            f.file_name = "not-exist.odt"
            f.folder = ROOT_FOLDER
            f
        end

        def self.test_files_list
            [
                self.table_template,
                self.table_data
            ]
        end
    end
end
