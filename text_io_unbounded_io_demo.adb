pragma Ada_2022;

with Ada.Strings.Unbounded;
with Ada.Text_IO;
with Ada.Text_IO.Unbounded_IO;

package body Text_IO_Unbounded_IO_Demo is

   package U renames Ada.Strings.Unbounded;
   package Uio renames Ada.Text_IO.Unbounded_IO;

   function Roundtrip_File (Path : String) return Boolean is
      use Ada.Text_IO;
      F    : File_Type;
      Orig : constant U.Unbounded_String :=
        U.To_Unbounded_String ("unbounded-io-wave23");
      Got  : U.Unbounded_String;
   begin
      Create (F, Out_File, Path);
      Uio.Put_Line (F, Orig);
      Close (F);

      Open (F, In_File, Path);
      Got := Uio.Get_Line (F);
      Close (F);

      return U.To_String (Got) = U.To_String (Orig);
   end Roundtrip_File;

end Text_IO_Unbounded_IO_Demo;
