/// @description Delete path
if (path_exists(path))
{path_delete(path);}
if (path_exists(sPath))
{path_delete(sPath);}
//make sure to delete the path once finished using it to prevent memory leaks