async function onRequest(context, url, request) {

  const host_start = request.host.replace(/\.[^.]+\.jfjf\.dk$/, "");

  if (host_start.includes("_")) {
    console.log("onRequest: old-style subdomain (\"_\"): " + request.host);
    return request;
  }

  const [fake_host, raw_port] = host_start.split("-port-");

  console.log({ fake_host, raw_port });

  let port = Number(raw_port);

  if (!port || isNaN(port)) {
    port = 443;
  }

  const host = fake_host.replaceAll("-dot-", ".");

  const incomingScheme = new URL(url).protocol.replace(":", "");
  const isWebSocket = incomingScheme === "ws" || incomingScheme === "wss";
  const scheme = isWebSocket
    ? (port === 443 ? "wss" : "ws")
    : (port === 443 ? "https" : "http");
  const originScheme = port === 443 ? "https" : "http";
  const originHost = port === 443 || port === 80 ? host : `${host}:${port}`;

  request.host = host;
  request.port = port;
  request.scheme = scheme;

  if (isWebSocket && request.headers["Origin"]) {
    request.headers["Origin"] = `${originScheme}://${originHost}`;
  }

  return request;
}

async function onResponse(context, url, request, response) {
  const host_start = request.host.replace(/\.[^.]+\.jfjf\.dk$/, "");

  if (host_start.includes("_")) {
    console.log("onResponse: old-style subdomain (\"_\"): " + request.host);

    console.log(url);

    const u = new URL(url);

    const newSubdomain = host_start
      .replaceAll("__", "-port-")
      .replaceAll("_", "-dot-");

    u.host = newSubdomain + u.host.slice(host_start.length);

    console.log("onResponse url: ", u.host);

    response.statusCode = 308;
    response.headers["Location"] = u.toString();
  }

  return response;
}
