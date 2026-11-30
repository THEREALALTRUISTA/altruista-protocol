# Ejemplo publico de integracion para comercios e IAs (Sin motores internos ni llaves)
import urllib.request, json

class AltruistaPublicGateway:
    def __init__(self, endpoint_url: str):
        self.endpoint = endpoint_url.rstrip("/")

    def consultar_precio_usd(self) -> dict:
        with urllib.request.urlopen(f"{self.endpoint}/v1/cotizar", timeout=10) as r:
            return json.loads(r.read().decode("utf-8"))

    def solicitar_liquidacion(self, monto_usd: float, comercio_id: str, destino: str) -> dict:
        payload = json.dumps({"monto_usd": monto_usd, "entidad_id": comercio_id, "wallet_destino": destino}).encode("utf-8")
        req = urllib.request.Request(f"{self.endpoint}/v1/enrutar", data=payload, headers={"Content-Type": "application/json"})
        with urllib.request.urlopen(req, timeout=10) as r:
            return json.loads(r.read().decode("utf-8"))
