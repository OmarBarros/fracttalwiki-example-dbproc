CREATE OR REPLACE FUNCTION maintenance.get_assets(_prm json)
RETURNS result_rpc AS $$
DECLARE
  _company_id int := (_prm->>'company_id')::int;
BEGIN
  RETURN QUERY SELECT id, name, status FROM assets WHERE company_id = _company_id;
END;
$$ LANGUAGE plpgsql;
