# ALTRUISTA (wALT) — Guía Oficial de Integración Comercial y Multired

## 1. Especificaciones Técnicas Verificadas (Mainnet)
- **Activo:** Wrapped ALTRUISTA (`wALT`)
- **Red Principal:** Arbitrum One (Chain ID: `42161`)
- **Contrato Oficial ERC-20:** `0x23aEC583918bE363B7e5a33dfa6c8e95CA60bd7D`
- **Decimales:** `8`
- **Pool Oficial Uniswap v3 (`wALT / WETH`, Fee `0.30%`):** `0xB8d5D135c1156DE4985a8cd1d750Ad1a87dFCe69`

## 2. Ecosistemas y Canales de Liquidación Soportados
- **Arbitrum One L2:** Liquidación nativa e intercambio directo en Uniswap v3 / 1inch.
- **Solana Mainnet (SPL):** Enrutamiento rápido de pagos comerciales y agentes IA (`fee` de red ~$0.00025 USD).
- **Base L2 & Polygon PoS:** Liquidación institucional compatible con pasarelas B2B.

## 3. Integración API para Comercios, Apps y Agentes IA
- **Endpoint de Liquidación:** `POST /v1/enrutar`
- **Cabeceras:** `Content-Type: application/json` | `x-api-key: TU_LLAVE_ALT_LIVE`
- **Cuerpo JSON:**
```json
{
  "monto_usd": 250.00,
  "entidad_id": "NOMBRE_DE_TU_COMERCIO",
  "wallet_destino": "TU_WALLET_ALT1_O_EVM"
}
```
- **Tarifas Institucionales por Volumen:**
  - Estándar Tier 3: `0.35%`
  - Empresa Tier 2 (`>= $100,000 USD`): `0.20%`
  - Institucional Tier 1 (`>= $1,000,000 USD`): `0.08%`
