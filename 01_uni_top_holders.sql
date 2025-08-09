SELECT 
  COALESCE(ens.name, CAST(t."to" AS VARCHAR)) AS wallet_or_ens,
  SUM(t.value) / 1e18 AS total_tokens
FROM erc20_ethereum.evt_transfer t
LEFT JOIN labels.ens ens
  ON t."to" = ens.address
WHERE t.contract_address = 0x1f9840a85d5af5bf1d1762f925bdaddc4201f984
GROUP BY COALESCE(ens.name, CAST(t."to" AS VARCHAR))
ORDER BY total_tokens DESC
LIMIT 10;
