#
# --------------------------------------------------------------------------------------------------------------------
# <copyright company="Aspose Pty Ltd" file="test_assemble_api.rb">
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

  require 'json'
  require 'tmpdir'
  require_relative './../test_context'
  require_relative './../test_file'

  class TestAssembleApi < TestContext

    MONEY_TEMPLATE = '<<[client]>> total: <<[total]:"C">>'
    MONEY_DATA = "{\"client\":\"J\u00fcrgen \u0141ukasz\",\"total\":1234.5}"
    CULTURES = {
      "en-US" => "J\u00fcrgen \u0141ukasz total: $1,234.50",
      "en-GB" => "J\u00fcrgen \u0141ukasz total: \u00a31,234.50"
    }

    def table_options(save_format)
      options = AssembleOptions.new
      options.template_file_info = TemplateFileInfo.new
      options.template_file_info.file_path = TestFile.table_template.path
      options.save_format = save_format
      options.report_data = read_test_file_text(TestFile.table_data)
      options
    end

    def test_assemble_document
      result = @assemble_api.assemble_document(AssembleDocumentRequest.new(table_options("pdf")))

      assert_equal "%PDF", read_result(result)[0, 4]
    end

    def test_assemble_document_to_storage
      options = table_options("pdf")
      options.output_path = OUT_FOLDER + "/report.pdf"

      result = @assemble_api.assemble_document(AssembleDocumentRequest.new(options))

      assert_equal options.output_path, JSON.parse(read_result_text(result))["path"]
      assert exists?(options.output_path)
    end

    def test_assemble_document_with_culture
      CULTURES.each do |culture, expected|
        path = OUT_FOLDER + "/money.txt"
        @file_api.upload_file(UploadFileRequest.new(path, create_temp_file("money.txt", MONEY_TEMPLATE)))
        options = AssembleOptions.new
        options.template_file_info = TemplateFileInfo.new
        options.template_file_info.file_path = path
        options.save_format = "txt"
        options.report_data = MONEY_DATA
        options.culture = culture

        result = @assemble_api.assemble_document(AssembleDocumentRequest.new(options))

        assert_includes read_result_text(result), expected
      end
    end

    def test_assemble_document_without_report_data
      options = table_options("pdf")
      options.report_data = ""

      error = assert_raises ApiClientError do
        @assemble_api.assemble_document(AssembleDocumentRequest.new(options))
      end

      assert_equal 400, error.code
      assert_includes error.message, "ReportData"
    end

    def test_assemble_document_direct
      request = AssembleDocumentDirectRequest.new("pdf",
                                                  File.open(local_path(TestFile.table_template), "rb"),
                                                  read_test_file_text(TestFile.table_data))

      result = @assemble_api.assemble_document_direct(request)

      assert_equal "%PDF", read_result(result)[0, 4]
    end

    def test_assemble_document_direct_with_culture
      CULTURES.each do |culture, expected|
        request = AssembleDocumentDirectRequest.new("txt", create_temp_file("money.txt", MONEY_TEMPLATE), MONEY_DATA, culture)

        result = @assemble_api.assemble_document_direct(request)

        assert_includes read_result_text(result), expected
      end
    end

    def test_assemble_document_direct_unsupported_format
      request = AssembleDocumentDirectRequest.new("zzz", create_temp_file("money.txt", MONEY_TEMPLATE), MONEY_DATA)

      error = assert_raises ApiClientError do
        @assemble_api.assemble_document_direct(request)
      end

      assert_equal 400, error.code
      assert_equal "Format 'zzz' is not supported.", error.message
    end

    def test_assemble_document_direct_missing_parameter
      request = AssembleDocumentDirectRequest.new("pdf", nil, MONEY_DATA)

      error = assert_raises ArgumentError do
        @assemble_api.assemble_document_direct(request)
      end

      assert_includes error.message, "Missing the required parameter template when calling AssembleApi.assemble_document_direct"
    end

  end
end
