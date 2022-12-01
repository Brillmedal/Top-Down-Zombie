// on script run calculate if chunk variable is located +-2 from current chunk, then place 3 chunks ahead on opposing side; leapfrog over current chunk.
function scr_chunk_yup()
{


with (obj_camera)
	{
		if chunk1y == (chunk_y+2) {chunk1y -=3}
		if chunk2y == (chunk_y+2) {chunk2y -=3}
		if chunk3y == (chunk_y+2) {chunk3y -=3}
		if chunk4y == (chunk_y+2) {chunk4y -=3}
		if chunk5y == (chunk_y+2) {chunk5y -=3}
		if chunk6y == (chunk_y+2) {chunk6y -=3}
		if chunk7y == (chunk_y+2) {chunk7y -=3}
		if chunk8y == (chunk_y+2) {chunk8y -=3}
		if chunk9y == (chunk_y+2) {chunk9y -=3}
	}


}