///@description Destroy grid
mp_grid_destroy(global.enemyGrid);
//It is necessary that you call this whenever the mp_grid is finished with or you could potentially get a memory leak,
//meaning that your game will slow down over time and eventually crash