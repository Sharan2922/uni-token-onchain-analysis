SELECT 
  DATE_TRUNC('day', t.evt_block_time) AS day,
  COUNT(*) AS transfers
FROM erc20_ethereum.evt_transfer t
WHERE t.contract_address = 0x1f9840a85d5af5bf1d1762f925bdaddc4201f984
GROUP BY DATE_TRUNC('day', t.evt_block_time)
ORDER BY day;
