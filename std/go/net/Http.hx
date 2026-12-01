package go.net;

/**
    Package http provides HTTP client and server implementations.
    
    [Get], [Head], [Post], and [PostForm] make HTTP (or HTTPS) requests:
    
    	resp, err := http.Get("http://example.com/")
    	...
    	resp, err := http.Post("http://example.com/upload", "image/jpeg", &buf)
    	...
    	resp, err := http.PostForm("http://example.com/form",
    		url.Values{"key": {"Value"}, "id": {"123"}})
    
    The caller must close the response body when finished with it:
    
    	resp, err := http.Get("http://example.com/")
    	if err != nil {
    		// handle error
    	}
    	defer resp.Body.Close()
    	body, err := io.ReadAll(resp.Body)
    	// ...
    
    # Clients and Transports
    
    For control over HTTP client headers, redirect policy, and other
    settings, create a [Client]:
    
    	client := &http.Client{
    		CheckRedirect: redirectPolicyFunc,
    	}
    
    	resp, err := client.Get("http://example.com")
    	// ...
    
    	req, err := http.NewRequest("GET", "http://example.com", nil)
    	// ...
    	req.Header.Add("If-None-Match", `W/"wyzzy"`)
    	resp, err := client.Do(req)
    	// ...
    
    For control over proxies, TLS configuration, keep-alives,
    compression, and other settings, create a [Transport]:
    
    	tr := &http.Transport{
    		MaxIdleConns:       10,
    		IdleConnTimeout:    30 * time.Second,
    		DisableCompression: true,
    	}
    	client := &http.Client{Transport: tr}
    	resp, err := client.Get("https://example.com")
    
    Clients and Transports are safe for concurrent use by multiple
    goroutines and for efficiency should only be created once and re-used.
    
    # Servers
    
    ListenAndServe starts an HTTP server with a given address and handler.
    The handler is usually nil, which means to use [DefaultServeMux].
    [Handle] and [HandleFunc] add handlers to [DefaultServeMux]:
    
    	http.Handle("/foo", fooHandler)
    
    	http.HandleFunc("/bar", func(w http.ResponseWriter, r *http.Request) {
    		fmt.Fprintf(w, "Hello, %q", html.EscapeString(r.URL.Path))
    	})
    
    	log.Fatal(http.ListenAndServe(":8080", nil))
    
    More control over the server's behavior is available by creating a
    custom Server:
    
    	s := &http.Server{
    		Addr:           ":8080",
    		Handler:        myHandler,
    		ReadTimeout:    10 * time.Second,
    		WriteTimeout:   10 * time.Second,
    		MaxHeaderBytes: 1 << 20,
    	}
    	log.Fatal(s.ListenAndServe())
    
    # HTTP/2
    
    The http package has transparent support for the HTTP/2 protocol.
    
    [Server] and [DefaultTransport] automatically enable HTTP/2 support
    when using HTTPS. [Transport] does not enable HTTP/2 by default.
    
    To enable or disable support for HTTP/1, HTTP/2, and/or unencrypted HTTP/2,
    see the [Server.Protocols] and [Transport.Protocols] configuration fields.
    
    To configure advanced HTTP/2 features, see the [Server.HTTP2] and
    [Transport.HTTP2] configuration fields.
    
    Alternatively, the following GODEBUG settings are currently supported:
    
    	GODEBUG=http2client=0  # disable HTTP/2 client support
    	GODEBUG=http2server=0  # disable HTTP/2 server support
    	GODEBUG=http2debug=1   # enable verbose HTTP/2 debug logs
    	GODEBUG=http2debug=2   # ... even more verbose, with frame dumps
    
    The "omithttp2" build tag may be used to disable the HTTP/2 implementation
    contained in the http package.
**/
@:go.Type({ name: "http", instanceName: "http.http", imports: ["net/http"] })
extern class Http {

    /**
        DefaultMaxHeaderBytes is the maximum permitted size of the headers
        in an HTTP request.
        This can be overridden by setting [Server.MaxHeaderBytes].
    **/
    @:native("DefaultMaxHeaderBytes") static final defaultMaxHeaderBytes: go.GoInt;
    /**
        DefaultMaxHeaderValueCount is the maximum permitted number of
        header values in an HTTP request.
        This can be overridden by setting [Server.MaxHeaderValueCount].
    **/
    @:native("DefaultMaxHeaderValueCount") static final defaultMaxHeaderValueCount: go.GoInt;
    /**
        DefaultMaxIdleConnsPerHost is the default value of [Transport]'s
        MaxIdleConnsPerHost.
    **/
    @:native("DefaultMaxIdleConnsPerHost") static final defaultMaxIdleConnsPerHost: go.GoInt;
    /**
        Common HTTP methods.
        
        Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    **/
    @:native("MethodConnect") static final methodConnect: String;
    /**
        Common HTTP methods.
        
        Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    **/
    @:native("MethodDelete") static final methodDelete: String;
    /**
        Common HTTP methods.
        
        Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    **/
    @:native("MethodGet") static final methodGet: String;
    /**
        Common HTTP methods.
        
        Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    **/
    @:native("MethodHead") static final methodHead: String;
    /**
        Common HTTP methods.
        
        Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    **/
    @:native("MethodOptions") static final methodOptions: String;
    /**
        Common HTTP methods.
        
        Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    **/
    @:native("MethodPatch") static final methodPatch: String;
    /**
        Common HTTP methods.
        
        Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    **/
    @:native("MethodPost") static final methodPost: String;
    /**
        Common HTTP methods.
        
        Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    **/
    @:native("MethodPut") static final methodPut: String;
    /**
        Common HTTP methods.
        
        Unless otherwise noted, these are defined in RFC 7231 section 4.3.
    **/
    @:native("MethodTrace") static final methodTrace: String;
    @:native("SameSiteDefaultMode") static final sameSiteDefaultMode: go.net.http.SameSite;
    @:native("SameSiteLaxMode") static final sameSiteLaxMode: go.net.http.SameSite;
    @:native("SameSiteNoneMode") static final sameSiteNoneMode: go.net.http.SameSite;
    @:native("SameSiteStrictMode") static final sameSiteStrictMode: go.net.http.SameSite;
    @:native("StateActive") static final stateActive: go.net.http.ConnState;
    @:native("StateClosed") static final stateClosed: go.net.http.ConnState;
    @:native("StateHijacked") static final stateHijacked: go.net.http.ConnState;
    @:native("StateIdle") static final stateIdle: go.net.http.ConnState;
    @:native("StateNew") static final stateNew: go.net.http.ConnState;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusAccepted") static final statusAccepted: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusAlreadyReported") static final statusAlreadyReported: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusBadGateway") static final statusBadGateway: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusBadRequest") static final statusBadRequest: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusConflict") static final statusConflict: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusContinue") static final statusContinue: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusCreated") static final statusCreated: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusEarlyHints") static final statusEarlyHints: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusExpectationFailed") static final statusExpectationFailed: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusFailedDependency") static final statusFailedDependency: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusForbidden") static final statusForbidden: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusFound") static final statusFound: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusGatewayTimeout") static final statusGatewayTimeout: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusGone") static final statusGone: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusHTTPVersionNotSupported") static final statusHTTPVersionNotSupported: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusIMUsed") static final statusIMUsed: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusInsufficientStorage") static final statusInsufficientStorage: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusInternalServerError") static final statusInternalServerError: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusLengthRequired") static final statusLengthRequired: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusLocked") static final statusLocked: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusLoopDetected") static final statusLoopDetected: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusMethodNotAllowed") static final statusMethodNotAllowed: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusMisdirectedRequest") static final statusMisdirectedRequest: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusMovedPermanently") static final statusMovedPermanently: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusMultiStatus") static final statusMultiStatus: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusMultipleChoices") static final statusMultipleChoices: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusNetworkAuthenticationRequired") static final statusNetworkAuthenticationRequired: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusNoContent") static final statusNoContent: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusNonAuthoritativeInfo") static final statusNonAuthoritativeInfo: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusNotAcceptable") static final statusNotAcceptable: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusNotExtended") static final statusNotExtended: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusNotFound") static final statusNotFound: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusNotImplemented") static final statusNotImplemented: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusNotModified") static final statusNotModified: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusOK") static final statusOK: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusPartialContent") static final statusPartialContent: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusPaymentRequired") static final statusPaymentRequired: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusPermanentRedirect") static final statusPermanentRedirect: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusPreconditionFailed") static final statusPreconditionFailed: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusPreconditionRequired") static final statusPreconditionRequired: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusProcessing") static final statusProcessing: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusProxyAuthRequired") static final statusProxyAuthRequired: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusRequestEntityTooLarge") static final statusRequestEntityTooLarge: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusRequestHeaderFieldsTooLarge") static final statusRequestHeaderFieldsTooLarge: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusRequestTimeout") static final statusRequestTimeout: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusRequestURITooLong") static final statusRequestURITooLong: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusRequestedRangeNotSatisfiable") static final statusRequestedRangeNotSatisfiable: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusResetContent") static final statusResetContent: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusSeeOther") static final statusSeeOther: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusServiceUnavailable") static final statusServiceUnavailable: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusSwitchingProtocols") static final statusSwitchingProtocols: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusTeapot") static final statusTeapot: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusTemporaryRedirect") static final statusTemporaryRedirect: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusTooEarly") static final statusTooEarly: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusTooManyRequests") static final statusTooManyRequests: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusUnauthorized") static final statusUnauthorized: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusUnavailableForLegalReasons") static final statusUnavailableForLegalReasons: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusUnprocessableEntity") static final statusUnprocessableEntity: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusUnsupportedMediaType") static final statusUnsupportedMediaType: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusUpgradeRequired") static final statusUpgradeRequired: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusUseProxy") static final statusUseProxy: go.GoInt;
    /**
        HTTP status codes as registered with IANA.
        See: https://www.iana.org/assignments/http-status-codes/http-status-codes.xhtml
    **/
    @:native("StatusVariantAlsoNegotiates") static final statusVariantAlsoNegotiates: go.GoInt;
    /**
        TimeFormat is the time format to use when generating times in HTTP
        headers. It is like [time.RFC1123] but hard-codes GMT as the time
        zone. The time being formatted must be in UTC for Format to
        generate the correct format.
        
        For parsing this time format, see [ParseTime].
    **/
    @:native("TimeFormat") static final timeFormat: String;
    /**
        TrailerPrefix is a magic prefix for [ResponseWriter.Header] map keys
        that, if present, signals that the map entry is actually for
        the response trailers, and not the response headers. The prefix
        is stripped after the ServeHTTP call finishes and the values are
        sent in the trailers.
        
        This mechanism is intended only for trailers that are not known
        prior to the headers being written. If the set of trailers is fixed
        or known before the header is written, the normal Go trailers mechanism
        is preferred:
        
        	https://pkg.go.dev/net/http#ResponseWriter
        	https://pkg.go.dev/net/http#example-ResponseWriter-Trailers
    **/
    @:native("TrailerPrefix") static final trailerPrefix: String;

    /**
        DefaultClient is the default [Client] and is used by [Get], [Head], and [Post].
    **/
    @:native("DefaultClient") static var defaultClient: go.Pointer<go.net.http.Client>;
    /**
        DefaultServeMux is the default [ServeMux] used by [Serve].
    **/
    @:native("DefaultServeMux") static var defaultServeMux: go.Pointer<go.net.http.ServeMux>;
    /**
        DefaultTransport is the default implementation of [Transport] and is
        used by [DefaultClient]. It establishes network connections as needed
        and caches them for reuse by subsequent calls. It uses HTTP proxies
        as directed by the environment variables HTTP_PROXY, HTTPS_PROXY
        and NO_PROXY (or the lowercase versions thereof).
    **/
    @:native("DefaultTransport") static var defaultTransport: go.net.http.RoundTripper;
    /**
        ErrAbortHandler is a sentinel panic value to abort a handler.
        While any panic from ServeHTTP aborts the response to the client,
        panicking with ErrAbortHandler also suppresses logging of a stack
        trace to the server's error log.
    **/
    @:native("ErrAbortHandler") static var errAbortHandler: go.Error;
    /**
        Errors used by the HTTP server.
    **/
    @:native("ErrBodyNotAllowed") static var errBodyNotAllowed: go.Error;
    /**
        ErrBodyReadAfterClose is returned when reading a [Request] or [Response]
        Body after the body has been closed. This typically happens when the body is
        read after an HTTP [Handler] calls WriteHeader or Write on its
        [ResponseWriter].
    **/
    @:native("ErrBodyReadAfterClose") static var errBodyReadAfterClose: go.Error;
    /**
        Errors used by the HTTP server.
    **/
    @:native("ErrContentLength") static var errContentLength: go.Error;
    /**
        ErrHandlerTimeout is returned on [ResponseWriter] Write calls
        in handlers which have timed out.
    **/
    @:native("ErrHandlerTimeout") static var errHandlerTimeout: go.Error;
    @:native("ErrHeaderTooLong") static var errHeaderTooLong: go.Pointer<go.net.http.ProtocolError>;
    /**
        Errors used by the HTTP server.
    **/
    @:native("ErrHijacked") static var errHijacked: go.Error;
    /**
        ErrLineTooLong is returned when reading request or response bodies
        with malformed chunked encoding.
    **/
    @:native("ErrLineTooLong") static var errLineTooLong: go.Error;
    @:native("ErrMissingBoundary") static var errMissingBoundary: go.Pointer<go.net.http.ProtocolError>;
    @:native("ErrMissingContentLength") static var errMissingContentLength: go.Pointer<go.net.http.ProtocolError>;
    /**
        ErrMissingFile is returned by FormFile when the provided file field name
        is either not present in the request or not a file field.
    **/
    @:native("ErrMissingFile") static var errMissingFile: go.Error;
    /**
        ErrNoCookie is returned by Request's Cookie method when a cookie is not found.
    **/
    @:native("ErrNoCookie") static var errNoCookie: go.Error;
    /**
        ErrNoLocation is returned by the [Response.Location] method
        when no Location header is present.
    **/
    @:native("ErrNoLocation") static var errNoLocation: go.Error;
    @:native("ErrNotMultipart") static var errNotMultipart: go.Pointer<go.net.http.ProtocolError>;
    @:native("ErrNotSupported") static var errNotSupported: go.Pointer<go.net.http.ProtocolError>;
    /**
        ErrSchemeMismatch is returned when a server returns an HTTP response to an HTTPS client.
    **/
    @:native("ErrSchemeMismatch") static var errSchemeMismatch: go.Error;
    /**
        ErrServerClosed is returned by the [Server.Serve], [ServeTLS], [ListenAndServe],
        and [ListenAndServeTLS] methods after a call to [Server.Shutdown] or [Server.Close].
    **/
    @:native("ErrServerClosed") static var errServerClosed: go.Error;
    @:native("ErrShortBody") static var errShortBody: go.Pointer<go.net.http.ProtocolError>;
    /**
        ErrSkipAltProtocol is a sentinel error value defined by Transport.RegisterProtocol.
    **/
    @:native("ErrSkipAltProtocol") static var errSkipAltProtocol: go.Error;
    @:native("ErrUnexpectedTrailer") static var errUnexpectedTrailer: go.Pointer<go.net.http.ProtocolError>;
    /**
        ErrUseLastResponse can be returned by Client.CheckRedirect hooks to
        control how redirects are processed. If returned, the next request
        is not sent and the most recent response is returned with its body
        unclosed.
    **/
    @:native("ErrUseLastResponse") static var errUseLastResponse: go.Error;
    /**
        Errors used by the HTTP server.
    **/
    @:native("ErrWriteAfterFlush") static var errWriteAfterFlush: go.Error;
    @:native("LocalAddrContextKey") static var localAddrContextKey: go.Pointer<go.net.http.ContextKey>;
    /**
        NoBody is an [io.ReadCloser] with no bytes. Read always returns EOF
        and Close always returns nil. It can be used in an outgoing client
        request to explicitly signal that a request has zero bytes.
        An alternative, however, is to simply set [Request.Body] to nil.
    **/
    @:native("NoBody") static var noBody: go.net.http.NoBody_;
    @:native("ServerContextKey") static var serverContextKey: go.Pointer<go.net.http.ContextKey>;

    /**
        AllowQuerySemicolons returns a handler that serves requests by converting any
        unescaped semicolons in the URL query to ampersands, and invoking the handler h.
        
        This restores the pre-Go 1.17 behavior of splitting query parameters on both
        semicolons and ampersands. (See golang.org/issue/25192). Note that this
        behavior doesn't match that of many proxies, and the mismatch can lead to
        security issues.
        
        AllowQuerySemicolons should be invoked before [Request.ParseForm] is called.
    **/
    @:native("AllowQuerySemicolons") static function allowQuerySemicolons(h: go.net.http.Handler): (go.net.http.Handler);
    /**
        CanonicalHeaderKey returns the canonical format of the
        header key s. The canonicalization converts the first
        letter and any letter following a hyphen to upper case;
        the rest are converted to lowercase. For example, the
        canonical key for "accept-encoding" is "Accept-Encoding".
        If s contains a space or invalid header field bytes, it is
        returned without modifications.
    **/
    @:native("CanonicalHeaderKey") static function canonicalHeaderKey(s: String): (String);
    /**
        DetectContentType implements the algorithm described
        at https://mimesniff.spec.whatwg.org/ to determine the
        Content-Type of the given data. It considers at most the
        first 512 bytes of data. DetectContentType always returns
        a valid MIME type: if it cannot determine a more specific one, it
        returns "application/octet-stream".
    **/
    @:native("DetectContentType") static function detectContentType(data: go.Slice<go.Byte>): (String);
    /**
        Error replies to the request with the specified error message and HTTP code.
        It does not otherwise end the request; the caller should ensure no further
        writes are done to w.
        The error message should be plain text.
        
        Error deletes the Content-Length header,
        sets Content-Type to “text/plain; charset=utf-8”,
        and sets X-Content-Type-Options to “nosniff”.
        This configures the header properly for the error message,
        in case the caller had set it up expecting a successful output.
    **/
    @:native("Error") static function error(w: go.net.http.ResponseWriter, error: String, code: go.GoInt): Void;
    /**
        FS converts fsys to a [FileSystem] implementation,
        for use with [FileServer] and [NewFileTransport].
        The files provided by fsys must implement [io.Seeker].
    **/
    @:native("FS") static function FS(fsys: go.io.fs.FS): (go.net.http.FileSystem);
    /**
        FileServer returns a handler that serves HTTP requests
        with the contents of the file system rooted at root.
        
        As a special case, the returned file server redirects any request
        ending in "/index.html" to the same path, without the final
        "index.html".
        
        To use the operating system's file system implementation,
        use [http.Dir]:
        
        	http.Handle("/", http.FileServer(http.Dir("/tmp")))
        
        To use an [fs.FS] implementation, use [http.FileServerFS] instead.
    **/
    @:native("FileServer") static function fileServer(root: go.net.http.FileSystem): (go.net.http.Handler);
    /**
        FileServerFS returns a handler that serves HTTP requests
        with the contents of the file system fsys.
        The files provided by fsys must implement [io.Seeker].
        
        As a special case, the returned file server redirects any request
        ending in "/index.html" to the same path, without the final
        "index.html".
        
        	http.Handle("/", http.FileServerFS(fsys))
    **/
    @:native("FileServerFS") static function fileServerFS(root: go.io.fs.FS): (go.net.http.Handler);
    /**
        Get issues a GET to the specified URL. If the response is one of
        the following redirect codes, Get follows the redirect, up to a
        maximum of 10 redirects:
        
        	301 (Moved Permanently)
        	302 (Found)
        	303 (See Other)
        	307 (Temporary Redirect)
        	308 (Permanent Redirect)
        
        An error is returned if there were too many redirects or if there
        was an HTTP protocol error. A non-2xx response doesn't cause an
        error. Any returned error will be of type [*url.Error]. The url.Error
        value's Timeout method will report true if the request timed out.
        
        When err is nil, resp always contains a non-nil resp.Body.
        Caller should close resp.Body when done reading from it.
        
        Get is a wrapper around DefaultClient.Get.
        
        To make a request with custom headers, use [NewRequest] and
        DefaultClient.Do.
        
        To make a request with a specified context.Context, use [NewRequestWithContext]
        and DefaultClient.Do.
    **/
    @:native("Get") static function get(url: String): (go.Result<go.Pointer<go.net.http.Response>>);
    /**
        Handle registers the handler for the given pattern in [DefaultServeMux].
        The documentation for [ServeMux] explains how patterns are matched.
    **/
    @:native("Handle") static function handle(pattern: String, handler: go.net.http.Handler): Void;
    /**
        HandleFunc registers the handler function for the given pattern in [DefaultServeMux].
        The documentation for [ServeMux] explains how patterns are matched.
    **/
    @:native("HandleFunc") static function handleFunc(pattern: String, handler: (p0: go.net.http.ResponseWriter, p1: go.Pointer<go.net.http.Request>) -> Void): Void;
    /**
        Head issues a HEAD to the specified URL. If the response is one of
        the following redirect codes, Head follows the redirect, up to a
        maximum of 10 redirects:
        
        	301 (Moved Permanently)
        	302 (Found)
        	303 (See Other)
        	307 (Temporary Redirect)
        	308 (Permanent Redirect)
        
        Head is a wrapper around DefaultClient.Head.
        
        To make a request with a specified [context.Context], use [NewRequestWithContext]
        and DefaultClient.Do.
    **/
    @:native("Head") static function head(url: String): (go.Result<go.Pointer<go.net.http.Response>>);
    /**
        ListenAndServe listens on the TCP network address addr and then calls
        [Serve] with handler to handle requests on incoming connections.
        Accepted connections are configured to enable TCP keep-alives.
        
        The handler is typically nil, in which case [DefaultServeMux] is used.
        
        ListenAndServe always returns a non-nil error.
    **/
    @:native("ListenAndServe") static function listenAndServe(addr: String, handler: go.net.http.Handler): (go.Error);
    /**
        ListenAndServeTLS acts identically to [ListenAndServe], except that it
        expects HTTPS connections. Additionally, files containing a certificate and
        matching private key for the server must be provided. If the certificate
        is signed by a certificate authority, the certFile should be the concatenation
        of the server's certificate, any intermediates, and the CA's certificate.
    **/
    @:native("ListenAndServeTLS") static function listenAndServeTLS(addr: String, certFile: String, keyFile: String, handler: go.net.http.Handler): (go.Error);
    /**
        MaxBytesHandler returns a [Handler] that runs h with its [ResponseWriter] and [Request.Body] wrapped by a MaxBytesReader.
    **/
    @:native("MaxBytesHandler") static function maxBytesHandler(h: go.net.http.Handler, n: go.Int64): (go.net.http.Handler);
    /**
        MaxBytesReader is similar to [io.LimitReader] but is intended for
        limiting the size of incoming request bodies. In contrast to
        io.LimitReader, MaxBytesReader's result is a ReadCloser, returns a
        non-nil error of type [*MaxBytesError] for a Read beyond the limit,
        and closes the underlying reader when its Close method is called.
        
        MaxBytesReader prevents clients from accidentally or maliciously
        sending a large request and wasting server resources. If possible,
        it tells the [ResponseWriter] to close the connection after the limit
        has been reached.
    **/
    @:native("MaxBytesReader") static function maxBytesReader(w: go.net.http.ResponseWriter, r: go.io.ReadCloser, n: go.Int64): (go.io.ReadCloser);
    /**
        NewCrossOriginProtection returns a new [CrossOriginProtection] value.
    **/
    @:native("NewCrossOriginProtection") static function newCrossOriginProtection(): (go.Pointer<go.net.http.CrossOriginProtection>);
    /**
        NewFileTransport returns a new [RoundTripper], serving the provided
        [FileSystem]. The returned RoundTripper ignores the URL host in its
        incoming requests, as well as most other properties of the
        request.
        
        The typical use case for NewFileTransport is to register the "file"
        protocol with a [Transport], as in:
        
        	t := &http.Transport{}
        	t.RegisterProtocol("file", http.NewFileTransport(http.Dir("/")))
        	c := &http.Client{Transport: t}
        	res, err := c.Get("file:///etc/passwd")
        	...
    **/
    @:native("NewFileTransport") static function newFileTransport(fs: go.net.http.FileSystem): (go.net.http.RoundTripper);
    /**
        NewFileTransportFS returns a new [RoundTripper], serving the provided
        file system fsys. The returned RoundTripper ignores the URL host in its
        incoming requests, as well as most other properties of the
        request. The files provided by fsys must implement [io.Seeker].
        
        The typical use case for NewFileTransportFS is to register the "file"
        protocol with a [Transport], as in:
        
        	fsys := os.DirFS("/")
        	t := &http.Transport{}
        	t.RegisterProtocol("file", http.NewFileTransportFS(fsys))
        	c := &http.Client{Transport: t}
        	res, err := c.Get("file:///etc/passwd")
        	...
    **/
    @:native("NewFileTransportFS") static function newFileTransportFS(fsys: go.io.fs.FS): (go.net.http.RoundTripper);
    /**
        NewRequest wraps [NewRequestWithContext] using [context.Background].
    **/
    @:native("NewRequest") static function newRequest(method: String, url: String, body: go.io.Reader): (go.Result<go.Pointer<go.net.http.Request>>);
    /**
        NewRequestWithContext returns a new [Request] given a method, URL, and
        optional body.
        
        If the provided body is also an [io.Closer], the returned
        [Request.Body] is set to body and will be closed (possibly
        asynchronously) by the Client methods Do, Post, and PostForm,
        and [Transport.RoundTrip].
        
        NewRequestWithContext returns a Request suitable for use with
        [Client.Do] or [Transport.RoundTrip]. To create a request for use with
        testing a Server Handler, either use the [net/http/httptest.NewRequest] function,
        use [ReadRequest], or manually update the Request fields.
        For an outgoing client request, the context
        controls the entire lifetime of a request and its response:
        obtaining a connection, sending the request, and reading the
        response headers and body. See the [Request] type's documentation for
        the difference between inbound and outbound request fields.
        
        If body is of type [*bytes.Buffer], [*bytes.Reader], or
        [*strings.Reader], the returned request's ContentLength is set to its
        exact value (instead of -1), GetBody is populated (so 307 and 308
        redirects can replay the body), and Body is set to [NoBody] if the
        ContentLength is 0.
    **/
    @:native("NewRequestWithContext") static function newRequestWithContext(ctx: go.context.Context, method: String, url: String, body: go.io.Reader): (go.Result<go.Pointer<go.net.http.Request>>);
    /**
        NewResponseController creates a [ResponseController] for a request.
        
        The ResponseWriter should be the original value passed to the [Handler.ServeHTTP] method,
        or have an Unwrap method returning the original ResponseWriter.
        
        If the ResponseWriter implements any of the following methods, the ResponseController
        will call them as appropriate:
        
        	Flush()
        	FlushError() error // alternative Flush returning an error
        	Hijack() (net.Conn, *bufio.ReadWriter, error)
        	SetReadDeadline(deadline time.Time) error
        	SetWriteDeadline(deadline time.Time) error
        	EnableFullDuplex() error
        
        If the ResponseWriter does not support a method, ResponseController returns
        an error matching [ErrNotSupported].
    **/
    @:native("NewResponseController") static function newResponseController(rw: go.net.http.ResponseWriter): (go.Pointer<go.net.http.ResponseController>);
    /**
        NewServeMux allocates and returns a new [ServeMux].
    **/
    @:native("NewServeMux") static function newServeMux(): (go.Pointer<go.net.http.ServeMux>);
    /**
        NotFound replies to the request with an HTTP 404 not found error.
    **/
    @:native("NotFound") static function notFound(w: go.net.http.ResponseWriter, r: go.Pointer<go.net.http.Request>): Void;
    /**
        NotFoundHandler returns a simple request handler
        that replies to each request with a “404 page not found” reply.
    **/
    @:native("NotFoundHandler") static function notFoundHandler(): (go.net.http.Handler);
    /**
        ParseCookie parses a Cookie header value and returns all the cookies
        which were set in it. Since the same cookie name can appear multiple times
        the returned Values can contain more than one value for a given key.
    **/
    @:native("ParseCookie") static function parseCookie(line: String): (go.Result<go.Slice<go.Pointer<go.net.http.Cookie>>>);
    /**
        ParseHTTPVersion parses an HTTP version string according to RFC 7230, section 2.6.
        "HTTP/1.0" returns (1, 0, true). Note that strings without
        a minor version, such as "HTTP/2", are not valid.
    **/
    @:go.Tuple("major", "minor", "ok") @:native("ParseHTTPVersion") static function parseHTTPVersion(vers: String): (go.Tuple<{ major: go.GoInt, minor: go.GoInt, ok: Bool }>);
    /**
        ParseSetCookie parses a Set-Cookie header value and returns a cookie.
        It returns an error on syntax error.
    **/
    @:native("ParseSetCookie") static function parseSetCookie(line: String): (go.Result<go.Pointer<go.net.http.Cookie>>);
    /**
        ParseTime parses a time header (such as the Date: header),
        trying each of the three formats allowed by HTTP/1.1:
        [TimeFormat], [time.RFC850], and [time.ANSIC].
    **/
    @:native("ParseTime") static function parseTime(text: String): (go.Result<go.time.Time>);
    /**
        Post issues a POST to the specified URL.
        
        Caller should close resp.Body when done reading from it.
        
        If the provided body is an [io.Closer], it is closed after the
        request.
        
        Post is a wrapper around DefaultClient.Post.
        
        To set custom headers, use [NewRequest] and DefaultClient.Do.
        
        See the [Client.Do] method documentation for details on how redirects
        are handled.
        
        To make a request with a specified context.Context, use [NewRequestWithContext]
        and DefaultClient.Do.
    **/
    @:native("Post") static function post(url: String, contentType: String, body: go.io.Reader): (go.Result<go.Pointer<go.net.http.Response>>);
    /**
        PostForm issues a POST to the specified URL, with data's keys and
        values URL-encoded as the request body.
        
        The Content-Type header is set to application/x-www-form-urlencoded.
        To set other headers, use [NewRequest] and DefaultClient.Do.
        
        When err is nil, resp always contains a non-nil resp.Body.
        Caller should close resp.Body when done reading from it.
        
        PostForm is a wrapper around DefaultClient.PostForm.
        
        See the [Client.Do] method documentation for details on how redirects
        are handled.
        
        To make a request with a specified [context.Context], use [NewRequestWithContext]
        and DefaultClient.Do.
    **/
    @:native("PostForm") static function postForm(url: String, data: go.net.url.Values): (go.Result<go.Pointer<go.net.http.Response>>);
    /**
        ProxyFromEnvironment returns the URL of the proxy to use for a
        given request, as indicated by the environment variables
        HTTP_PROXY, HTTPS_PROXY and NO_PROXY (or the lowercase versions
        thereof). Requests use the proxy from the environment variable
        matching their scheme, unless excluded by NO_PROXY.
        
        The environment values may be either a complete URL or a
        "host[:port]", in which case the "http" scheme is assumed.
        An error is returned if the value is a different form.
        
        A nil URL and nil error are returned if no proxy is defined in the
        environment, or a proxy should not be used for the given request,
        as defined by NO_PROXY.
        
        As a special case, if req.URL.Host is "localhost" (with or without
        a port number), then a nil URL and nil error will be returned.
    **/
    @:native("ProxyFromEnvironment") static function proxyFromEnvironment(req: go.Pointer<go.net.http.Request>): (go.Result<go.Pointer<go.net.url.URL>>);
    /**
        ProxyURL returns a proxy function (for use in a [Transport])
        that always returns the same URL.
    **/
    @:native("ProxyURL") static function proxyURL(fixedURL: go.Pointer<go.net.url.URL>): ((p0: go.Pointer<go.net.http.Request>) -> (go.Result<go.Pointer<go.net.url.URL>>));
    /**
        ReadRequest reads and parses an incoming request from b.
        
        ReadRequest is a low-level function and should only be used for
        specialized applications; most code should use the [Server] to read
        requests and handle them via the [Handler] interface. ReadRequest
        only supports HTTP/1.x requests. For HTTP/2, use golang.org/x/net/http2.
    **/
    @:native("ReadRequest") static function readRequest(b: go.Pointer<go.bufio.Reader>): (go.Result<go.Pointer<go.net.http.Request>>);
    /**
        ReadResponse reads and returns an HTTP response from r.
        The req parameter optionally specifies the [Request] that corresponds
        to this [Response]. If nil, a GET request is assumed.
        Clients must call resp.Body.Close when finished reading resp.Body.
        After that call, clients can inspect resp.Trailer to find key/value
        pairs included in the response trailer.
    **/
    @:native("ReadResponse") static function readResponse(r: go.Pointer<go.bufio.Reader>, req: go.Pointer<go.net.http.Request>): (go.Result<go.Pointer<go.net.http.Response>>);
    /**
        Redirect replies to the request with a redirect to url,
        which may be a path relative to the request path.
        Any non-ASCII characters in url will be percent-encoded,
        but existing percent encodings will not be changed.
        
        The provided code should be in the 3xx range and is usually
        [StatusMovedPermanently], [StatusFound] or [StatusSeeOther].
        
        If the Content-Type header has not been set, [Redirect] sets it
        to "text/html; charset=utf-8" and writes a small HTML body.
        Setting the Content-Type header to any value, including nil,
        disables that behavior.
    **/
    @:native("Redirect") static function redirect(w: go.net.http.ResponseWriter, r: go.Pointer<go.net.http.Request>, url: String, code: go.GoInt): Void;
    /**
        RedirectHandler returns a request handler that redirects
        each request it receives to the given url using the given
        status code.
        
        The provided code should be in the 3xx range and is usually
        [StatusMovedPermanently], [StatusFound] or [StatusSeeOther].
    **/
    @:native("RedirectHandler") static function redirectHandler(url: String, code: go.GoInt): (go.net.http.Handler);
    /**
        Serve accepts incoming HTTP connections on the listener l,
        creating a new service goroutine for each. The service goroutines
        read requests and then call handler to reply to them.
        
        The handler is typically nil, in which case [DefaultServeMux] is used.
        
        HTTP/2 support is only enabled if the Listener returns [*tls.Conn]
        connections or connections which implement the same ConnectionState
        method as *tls.Conn, and the connection state indicates that the "h2"
        protocol was negotiated by ALPN.
        
        Serve always returns a non-nil error.
    **/
    @:native("Serve") static function serve(l: go.net.Listener, handler: go.net.http.Handler): (go.Error);
    /**
        ServeContent replies to the request using the content in the
        provided ReadSeeker. The main benefit of ServeContent over [io.Copy]
        is that it handles Range requests properly, sets the MIME type, and
        handles If-Match, If-Unmodified-Since, If-None-Match, If-Modified-Since,
        and If-Range requests.
        
        If the response's Content-Type header is not set, ServeContent
        first tries to deduce the type from name's file extension and,
        if that fails, falls back to reading the first block of the content
        and passing it to [DetectContentType].
        The name is otherwise unused; in particular it can be empty and is
        never sent in the response.
        
        If modtime is not the zero time or Unix epoch, ServeContent
        includes it in a Last-Modified header in the response. If the
        request includes an If-Modified-Since header, ServeContent uses
        modtime to decide whether the content needs to be sent at all.
        
        The content's Seek method must work: ServeContent uses
        a seek to the end of the content to determine its size.
        Note that [*os.File] implements the [io.ReadSeeker] interface.
        
        If the caller has set w's ETag header formatted per RFC 7232, section 2.3,
        ServeContent uses it to handle requests using If-Match, If-None-Match, or If-Range.
        
        If an error occurs when serving the request (for example, when
        handling an invalid range request), ServeContent responds with an
        error message. By default, ServeContent strips the Cache-Control,
        Content-Encoding, ETag, and Last-Modified headers from error responses.
        The GODEBUG setting httpservecontentkeepheaders=1 causes ServeContent
        to preserve these headers.
    **/
    @:native("ServeContent") static function serveContent(w: go.net.http.ResponseWriter, req: go.Pointer<go.net.http.Request>, name: String, modtime: go.time.Time, content: go.io.ReadSeeker): Void;
    /**
        ServeFile replies to the request with the contents of the named
        file or directory.
        
        If the provided file or directory name is a relative path, it is
        interpreted relative to the current directory and may ascend to
        parent directories. If the provided name is constructed from user
        input, it should be sanitized before calling [ServeFile].
        
        As a precaution, ServeFile will reject requests where r.URL.Path
        contains a ".." path element; this protects against callers who
        might unsafely use [filepath.Join] on r.URL.Path without sanitizing
        it and then use that filepath.Join result as the name argument.
        
        As another special case, ServeFile redirects any request where r.URL.Path
        ends in "/index.html" to the same path, without the final
        "index.html". To avoid such redirects either modify the path or
        use [ServeContent].
        
        Outside of those two special cases, ServeFile does not use
        r.URL.Path for selecting the file or directory to serve; only the
        file or directory provided in the name argument is used.
    **/
    @:native("ServeFile") static function serveFile(w: go.net.http.ResponseWriter, r: go.Pointer<go.net.http.Request>, name: String): Void;
    /**
        ServeFileFS replies to the request with the contents
        of the named file or directory from the file system fsys.
        The files provided by fsys must implement [io.Seeker].
        
        If the provided name is constructed from user input, it should be
        sanitized before calling [ServeFileFS].
        
        As a precaution, ServeFileFS will reject requests where r.URL.Path
        contains a ".." path element; this protects against callers who
        might unsafely use [filepath.Join] on r.URL.Path without sanitizing
        it and then use that filepath.Join result as the name argument.
        
        As another special case, ServeFileFS redirects any request where r.URL.Path
        ends in "/index.html" to the same path, without the final
        "index.html". To avoid such redirects either modify the path or
        use [ServeContent].
        
        Outside of those two special cases, ServeFileFS does not use
        r.URL.Path for selecting the file or directory to serve; only the
        file or directory provided in the name argument is used.
    **/
    @:native("ServeFileFS") static function serveFileFS(w: go.net.http.ResponseWriter, r: go.Pointer<go.net.http.Request>, fsys: go.io.fs.FS, name: String): Void;
    /**
        ServeTLS accepts incoming HTTPS connections on the listener l,
        creating a new service goroutine for each. The service goroutines
        read requests and then call handler to reply to them.
        
        The handler is typically nil, in which case [DefaultServeMux] is used.
        
        Additionally, files containing a certificate and matching private key
        for the server must be provided. If the certificate is signed by a
        certificate authority, the certFile should be the concatenation
        of the server's certificate, any intermediates, and the CA's certificate.
        
        ServeTLS always returns a non-nil error.
    **/
    @:native("ServeTLS") static function serveTLS(l: go.net.Listener, handler: go.net.http.Handler, certFile: String, keyFile: String): (go.Error);
    /**
        SetCookie adds a Set-Cookie header to the provided [ResponseWriter]'s headers.
        The provided cookie must have a valid Name. Invalid cookies may be
        silently dropped.
    **/
    @:native("SetCookie") static function setCookie(w: go.net.http.ResponseWriter, cookie: go.Pointer<go.net.http.Cookie>): Void;
    /**
        StatusText returns a text for the HTTP status code. It returns the empty
        string if the code is unknown.
    **/
    @:native("StatusText") static function statusText(code: go.GoInt): (String);
    /**
        StripPrefix returns a handler that serves HTTP requests by removing the
        given prefix from the request URL's Path (and RawPath if set) and invoking
        the handler h. StripPrefix handles a request for a path that doesn't begin
        with prefix by replying with an HTTP 404 not found error. The prefix must
        match exactly: if the prefix in the request contains escaped characters
        the reply is also an HTTP 404 not found error.
    **/
    @:native("StripPrefix") static function stripPrefix(prefix: String, h: go.net.http.Handler): (go.net.http.Handler);
    /**
        TimeoutHandler returns a [Handler] that runs h with the given time limit.
        
        The new Handler calls h.ServeHTTP to handle each request, but if a
        call runs for longer than its time limit, the handler responds with
        a 503 Service Unavailable error and the given message in its body.
        (If msg is empty, a suitable default message will be sent.)
        After such a timeout, writes by h to its [ResponseWriter] will return
        [ErrHandlerTimeout].
        
        TimeoutHandler supports the [Pusher] interface but does not support
        the [Hijacker] or [Flusher] interfaces.
    **/
    @:native("TimeoutHandler") static function timeoutHandler(h: go.net.http.Handler, dt: go.time.Duration, msg: String): (go.net.http.Handler);

}