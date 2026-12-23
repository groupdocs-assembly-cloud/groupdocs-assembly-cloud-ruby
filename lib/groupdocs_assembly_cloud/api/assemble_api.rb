# -----------------------------------------------------------------------------------
# <copyright company="Aspose Pty Ltd" file="assemble.rb">
#   Copyright (c) Aspose Pty Ltd
# </copyright>
# <summary>
#  Permission is hereby granted, free of charge, to any person obtaining a copy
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
# -----------------------------------------------------------------------------------

require 'uri'
require 'date'

module GroupDocsAssemblyCloud
  #
  # GroupDocs.Assembly Cloud API
  #
  class AssembleApi
    attr_accessor :config

    #make AssembleApi.new private 
    private_class_method :new

    # Initializes new instance of AssembleApi
    #
    # @param [config] Configuration 
    # @return [AssembleApi] New instance of AssembleApi
    def initialize(config)
      @config = config
      @api_client = ApiClient.new(config)
      @access_token = nil
    end

    # Initializes new instance of AssembleApi
    #
    # @param [app_sid] Application identifier (App SID)
    # @param [app_key] Application private key (App Key)
    # @return [AssembleApi] New instance of AssembleApi
    def self.from_keys(app_sid, app_key)
      config = Configuration.new(app_sid, app_key)
      return new(config)
    end

    # Initializes new instance of AssembleApi
    #
    # @param [config] Configuration 
    # @return [AssembleApi] New instance of AssembleApi
    def self.from_config(config)
      return new(config)
    end

    # Builds a document from a template in storage and XML or JSON data. Returns the document, or, when OutputPath is set, saves it to storage and returns a JSON description of the saved file (Name, Size, Path, Url).
    # 
    # @param request assemble_document_request
    # @return [File]
    def assemble_document(request)
      data, _status_code, _headers = assemble_document_with_http_info(request)
      data
    end

    # Builds a document from a template in storage and XML or JSON data. Returns the document, or, when OutputPath is set, saves it to storage and returns a JSON description of the saved file (Name, Size, Path, Url).
    # 
    # @param request assemble_document_request
    # @return [Array<(File, Fixnum, Hash)>]
    # File data, response status code and response headers
    def assemble_document_with_http_info(request)
      raise ArgumentError, 'Incorrect request type' unless request.is_a? AssembleDocumentRequest

      @api_client.config.logger.debug 'Calling API: AssembleApi.assemble_document ...' if @api_client.config.debugging
      # verify the required parameter 'assemble_options' is set
      raise ArgumentError, 'Missing the required parameter assemble_options when calling AssembleApi.assemble_document' if @api_client.config.client_side_validation && request.assemble_options.nil?
      # resource path
      local_var_path = '/assembly/assemble'

      # query parameters
      query_params = {}

      # header parameters
      header_params = {}
      # HTTP header 'Accept' (if needed)
      header_params['Accept'] = @api_client.select_header_accept(['application/json'])
      # HTTP header 'Content-Type'
      header_params['Content-Type'] = @api_client.select_header_content_type(['application/json'])

      # form parameters
      form_params = {}

      # http body (model)
      post_body = @api_client.object_to_http_body(request.assemble_options)
      data, status_code, headers = @api_client.call_api(:POST, local_var_path,
                                                        header_params: header_params,
                                                        query_params: query_params,
                                                        form_params: form_params,
                                                        body: post_body,
                                                        access_token: get_access_token,
                                                        return_type: 'File')
      if @api_client.config.debugging
        @api_client.config.logger.debug "API called:
        AssembleApi#assemble_document\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"
      end
      [data, status_code, headers]
    end

    # Builds a document using document template and XML or JSON data passed in request. Nothing is read from or written to storage.
    # 
    # @param request assemble_document_direct_request
    # @return [File]
    def assemble_document_direct(request)
      data, _status_code, _headers = assemble_document_direct_with_http_info(request)
      data
    end

    # Builds a document using document template and XML or JSON data passed in request. Nothing is read from or written to storage.
    # 
    # @param request assemble_document_direct_request
    # @return [Array<(File, Fixnum, Hash)>]
    # File data, response status code and response headers
    def assemble_document_direct_with_http_info(request)
      raise ArgumentError, 'Incorrect request type' unless request.is_a? AssembleDocumentDirectRequest

      @api_client.config.logger.debug 'Calling API: AssembleApi.assemble_document_direct ...' if @api_client.config.debugging
      # verify the required parameter 'save_format' is set
      raise ArgumentError, 'Missing the required parameter save_format when calling AssembleApi.assemble_document_direct' if @api_client.config.client_side_validation && request.save_format.nil?
      # verify the required parameter 'template' is set
      raise ArgumentError, 'Missing the required parameter template when calling AssembleApi.assemble_document_direct' if @api_client.config.client_side_validation && request.template.nil?
      # verify the required parameter 'report_data' is set
      raise ArgumentError, 'Missing the required parameter report_data when calling AssembleApi.assemble_document_direct' if @api_client.config.client_side_validation && request.report_data.nil?
      # resource path
      local_var_path = '/assembly/assemble'

      # query parameters
      query_params = {}
      query_params[downcase_first_letter('saveFormat')] = request.save_format
      if local_var_path.include? ('{' + downcase_first_letter('culture') + '}')
        local_var_path = local_var_path.sub('{' + downcase_first_letter('culture') + '}', request.culture.to_s)
      else
        query_params[downcase_first_letter('culture')] = request.culture unless request.culture.nil?
      end

      # header parameters
      header_params = {}
      # HTTP header 'Accept' (if needed)
      header_params['Accept'] = @api_client.select_header_accept(['application/json'])
      # HTTP header 'Content-Type'
      header_params['Content-Type'] = @api_client.select_header_content_type(['multipart/form-data'])

      # form parameters
      form_params = {}
      form_params[downcase_first_letter('Template')] = request.template
      form_params[downcase_first_letter('ReportData')] = request.report_data

      # http body (model)
      post_body = nil
      data, status_code, headers = @api_client.call_api(:PUT, local_var_path,
                                                        header_params: header_params,
                                                        query_params: query_params,
                                                        form_params: form_params,
                                                        body: post_body,
                                                        access_token: get_access_token,
                                                        return_type: 'File')
      if @api_client.config.debugging
        @api_client.config.logger.debug "API called:
        AssembleApi#assemble_document_direct\nData: #{data.inspect}\nStatus code: #{status_code}\nHeaders: #{headers}"
      end
      [data, status_code, headers]
    end

    #
    # Helper method to convert first letter to downcase
    #
    private def downcase_first_letter(str)
      value = str[0].downcase + str[1..-1]
      value
    end
                 
    #
    # Retrieves access token
    #
    private def get_access_token
        if @access_token.nil? then
          request_access_token
        end
        
        @access_token  
    end

    #
    # Gets a access token from server
    #
    private def request_access_token
        auth_config = Configuration.new(@config.app_sid, @config.app_key)
        auth_config.api_base_url = @config.api_base_url
        auth_config.debugging = @config.debugging
        auth_config.logger = @config.logger
        auth_config.temp_folder_path = @config.temp_folder_path
        auth_config.client_side_validation = @config.client_side_validation
        auth_config.api_version = ''

        auth_api_client = ApiClient.new(auth_config)

        request_url = "/connect/token"
        post_data = "grant_type=client_credentials&client_id=#{@config.app_sid}&client_secret=#{@config.app_key}"

        data, _status_code, _header = auth_api_client.call_api(:POST, request_url, :body => post_data, :return_type => 'Object')
        
        @access_token = data[:access_token]

        expires_in_seconds = data[:expires_in].to_i - 5 * 60 
        expires_in_days = Rational(expires_in_seconds, 60 * 60 * 24)
        @access_token_expires_at = DateTime.now + expires_in_days
    end
    
    # requires all files inside a directory from current dir
    # @param _dir can be relative path like '/lib' or "../lib"
    private def require_all(_dir)
      Dir[File.expand_path(File.join(File.dirname(File.absolute_path(__FILE__)), _dir)) + "/*.rb"].each do |file|
        require file
      end
    end
  end
end
 #
 # --------------------------------------------------------------------------------------------------------------------
 # <copyright company="Aspose Pty Ltd" file="assemble_document_request.rb">
 #   Copyright (c) Aspose Pty Ltd
 # </copyright>
 # <summary>
 #  Permission is hereby granted, free of charge, to any person obtaining a copy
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

  #
  # Request model for assemble_document operation.
  #
  class AssembleDocumentRequest

        # Assemble Options. It should be JSON or XML with TemplateFileInfo, SaveFormat, ReportData and etc.
        attr_accessor :assemble_options
	
        #
        # Initializes a new instance.
        # @param assemble_options Assemble Options. It should be JSON or XML with TemplateFileInfo, SaveFormat, ReportData and etc.
        def initialize(assemble_options)
           self.assemble_options = assemble_options
        end
  end
end
 #
 # --------------------------------------------------------------------------------------------------------------------
 # <copyright company="Aspose Pty Ltd" file="assemble_document_direct_request.rb">
 #   Copyright (c) Aspose Pty Ltd
 # </copyright>
 # <summary>
 #  Permission is hereby granted, free of charge, to any person obtaining a copy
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

  #
  # Request model for assemble_document_direct operation.
  #
  class AssembleDocumentDirectRequest

        # Save format of the document, e.g. pdf or docx.
        attr_accessor :save_format
        # Template file. Its extension tells the template format, e.g. template.docx.
        attr_accessor :template
        # Report data, JSON or XML.
        attr_accessor :report_data
        # Name of the culture which is used to format numbers, dates and currency in the document, e.g. "en-US" or "de-DE". The server culture is used by default.
        attr_accessor :culture
	
        #
        # Initializes a new instance.
        # @param save_format Save format of the document, e.g. pdf or docx.
        # @param template Template file. Its extension tells the template format, e.g. template.docx.
        # @param report_data Report data, JSON or XML.
        # @param culture Name of the culture which is used to format numbers, dates and currency in the document, e.g. "en-US" or "de-DE". The server culture is used by default.
        def initialize(save_format, template, report_data, culture = nil)
           self.save_format = save_format
           self.template = template
           self.report_data = report_data
           self.culture = culture
        end
  end
end
