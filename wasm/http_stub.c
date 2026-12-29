#include <http.h>
#include <stddef.h>

#define HTTP_UNAVAILABLE 501

static void set_error(int *ret, int *len)
{
	if (ret)
		*ret = HTTP_UNAVAILABLE;
	if (len)
		*len = 0;
}

void http_init(char *proxy)
{
	(void)proxy;
}

void http_done(void)
{
}

char *http_simple_get(char *uri, int *ret, int *len)
{
	(void)uri;
	set_error(ret, len);
	return NULL;
}

char *http_auth_get(char *uri, char *user, char *pass, char *session_id, int *ret, int *len)
{
	(void)uri;
	(void)user;
	(void)pass;
	(void)session_id;
	set_error(ret, len);
	return NULL;
}

char *http_simple_post(char *uri, char *data, int dlen, int *ret, int *len)
{
	(void)uri;
	(void)data;
	(void)dlen;
	set_error(ret, len);
	return NULL;
}

void http_auth_headers(void *ctx, char *user, char *pass, char *session_id)
{
	(void)ctx;
	(void)user;
	(void)pass;
	(void)session_id;
}

void *http_async_req_start(void *ctx, char *uri, char *data, int dlen, int keep)
{
	(void)ctx;
	(void)uri;
	(void)data;
	(void)dlen;
	(void)keep;
	return NULL;
}

void http_async_add_header(void *ctx, char *name, char *data)
{
	(void)ctx;
	(void)name;
	(void)data;
}

int http_async_req_status(void *ctx)
{
	(void)ctx;
	return 1;
}

void http_async_get_length(void *ctx, int *total, int *done)
{
	(void)ctx;
	if (total)
		*total = 0;
	if (done)
		*done = 0;
}

char *http_async_req_stop(void *ctx, int *ret, int *len)
{
	(void)ctx;
	set_error(ret, len);
	return NULL;
}

void http_async_req_close(void *ctx)
{
	(void)ctx;
}

char *http_multipart_post(char *uri, char **names, char **parts, int *plens, char *user, char *pass, char *session_id, int *ret, int *len)
{
	(void)uri;
	(void)names;
	(void)parts;
	(void)plens;
	(void)user;
	(void)pass;
	(void)session_id;
	set_error(ret, len);
	return NULL;
}

char *http_ret_text(int ret)
{
	if (ret == HTTP_UNAVAILABLE)
		return "Network features are unavailable in this build";
	return "Network request failed";
}
