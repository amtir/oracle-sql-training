

select sys_guid() from dual ;
-- D1C3781E10544CA0983F2E8A07C12E18 


    select substr(sys_guid(),1,8) || '-' || substr(sys_guid(),9,4) || '-' || substr(sys_guid(),13,4)  || '-' || substr(sys_guid(),21) 
    From dual;

create or replace function Generateguid
return char is 
V_Guid Char(40);
begin    
    select substr(sys_guid(),1,8) || '-' || substr(sys_guid(),9,4) || '-' || substr(sys_guid(),13,4)  || '-' || substr(sys_guid(),21) into V_guid
    From dual;
 return V_Guid;
exception
    when Others then
    dbms_output.put_line('Error ' || SQLERRM);
End Generateguid;


DECLARE 
    x char(40) := Generateguid();
BEGIN
    dbms_output.put_line('x : ' || x);
END;

