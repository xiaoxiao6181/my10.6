const ORIGIN = 'http://134.122.153.13';
const ORIGIN_HOST = 'api.rgtred1006d.cyou';

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const isApi =
      url.pathname.startsWith('/index/') ||
      url.pathname.startsWith('/upload/') ||
      url.pathname.startsWith('/akszadmin');

    if (request.method === 'OPTIONS' && isApi) {
      return new Response(null, { status: 204, headers: corsHeaders(request) });
    }

    if (isApi) {
      const dest = ORIGIN + url.pathname + url.search;
      const headers = new Headers(request.headers);
      headers.set('Host', ORIGIN_HOST);
      headers.set('Origin', 'https://' + ORIGIN_HOST);
      if (!headers.get('Referer')) headers.set('Referer', 'https://' + ORIGIN_HOST + '/');
      for (const h of [
        'cf-connecting-ip',
        'cf-ipcountry',
        'cf-ray',
        'cf-visitor',
        'x-forwarded-proto',
        'content-length',
      ]) {
        headers.delete(h);
      }
      const init = { method: request.method, headers, redirect: 'manual' };
      if (request.method !== 'GET' && request.method !== 'HEAD') {
        init.body = await request.arrayBuffer();
      }
      const resp = await fetch(dest, init);
      const out = new Headers(resp.headers);
      out.delete('content-encoding');
      out.delete('content-length');
      out.delete('transfer-encoding');
      const cors = corsHeaders(request);
      cors.forEach((v, k) => out.set(k, v));
      return new Response(resp.body, { status: resp.status, statusText: resp.statusText, headers: out });
    }

    return env.ASSETS.fetch(request);
  },
};

function corsHeaders(request) {
  const origin = request.headers.get('Origin') || '*';
  return {
    'Access-Control-Allow-Origin': origin,
    'Access-Control-Allow-Credentials': 'true',
    'Access-Control-Allow-Headers':
      'Origin, Content-Type, Accept, Authorization, X-Requested-With, token, Token, x-think-var, X-Think-Var, X-THINK-VAR, X-Request-ID, X-CSRF-Token',
    'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS, PATCH, HEAD',
    'Access-Control-Max-Age': '86400',
  };
}
