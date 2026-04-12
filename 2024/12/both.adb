with Ada.Text_IO; use Ada.Text_IO;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Hash;
with Ada.Containers.Indefinite_Hashed_Maps;

procedure Both is
  INPUT : constant array(1..4) of String(1..4) := (
    "AAAA",
    "BBCD",
    "BBCC",
    "EEEC"
  );

  type Ids is array(1..5) of Integer;

  package String_To_Integer_Hashed_Maps is new
    Ada.Containers.Indefinite_Hashed_Maps
      (Key_Type        => String,
       Element_Type    => Integer,
       Hash            => Ada.Strings.Hash,
       Equivalent_Keys => "=");

  package String_To_Integer_Array_Hashed_Maps is new
    Ada.Containers.Indefinite_Hashed_Maps
      (Key_Type        => String,
       Element_Type    => Ids,
       Hash            => Ada.Strings.Hash,
       Equivalent_Keys => "=");

  Regions : String_To_Integer_Hashed_Maps.Map;
  Mapping : String_To_Integer_Array_Hashed_Maps.Map;
  New_Key : String(1..5);

  use String_To_Integer_Hashed_Maps;

  function IsSamePlant(X1: Integer; Y1: Integer; X2: Integer; Y2: Integer) return Boolean is
  begin
    if X2 < 1 or else Y2 < 1 or else Y2 > INPUT'Length or else X2 > INPUT(Y2)'Length then
      return False;
    end if;
    return INPUT(Y1)(X1) = INPUT(Y2)(X2);
  end;

  procedure Explore(X: Integer; Y: Integer; Id: Integer) is
    Key : String := "" & Integer'Image(1000 * Y + X); --'
  begin
    if Regions.Find(Key) /= String_To_Integer_Hashed_Maps.No_Element then
      return;
    end if;
    Regions.Insert(Key => Key, New_Item => Id);
    if IsSamePlant(X, Y, X - 1, Y) then Explore(X - 1, Y, Id); end if;
    if IsSamePlant(X, Y, X + 1, Y) then Explore(X + 1, Y, Id); end if;
    if IsSamePlant(X, Y, X, Y - 1) then Explore(X, Y - 1, Id); end if;
    if IsSamePlant(X, Y, X, Y + 1) then Explore(X, Y + 1, Id); end if;
  end;
begin
  for Y in INPUT'Range loop --'
    for X in INPUT(Y)'Range loop --'
      Explore(X, Y, 1000 * Y + X);
    end loop;
  end loop;
  for C in Regions.Iterate loop
    Put_Line(Key(C) & " => " & Integer'Image(Regions(C))); --'
    New_Key := Integer'Image(Element(C)); --'
    if Mapping.Contains(New_Key) then
      Mapping.Replace(Key => New_Key, New_Item => Integer'Value(Key(C))); --'
    else
      Mapping.Insert(Key => New_Key, New_Item => Integer'Value(Key(C))); --'
    end if;
  end loop;
  for M in Mapping.Iterate loop
    Put_Line(Key(M) & " -> " & Integer'Image(Element(M))); --'
  end loop;
end Both;
