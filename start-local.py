from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import quote
import threading
import webbrowser

HOST = "127.0.0.1"
PORT = 6500
ROOT = Path(__file__).resolve().parent
PAGE = "Prepare Transaction v0.1.html"


def main():
    handler = partial(SimpleHTTPRequestHandler, directory=str(ROOT))
    try:
        server = ThreadingHTTPServer((HOST, PORT), handler)
    except OSError as error:
        print(f"Não foi possível iniciar o servidor em {HOST}:{PORT}: {error}")
        raise SystemExit(1)

    url = f"http://{HOST}:{PORT}/{quote(PAGE)}"
    with server:
        timer = threading.Timer(0.5, lambda: webbrowser.open(url))
        timer.daemon = True
        timer.start()
        print(f"Servidor local em {url}")
        print("Prime em Ctrl+C para parar.")
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass


if __name__ == "__main__":
    main()
