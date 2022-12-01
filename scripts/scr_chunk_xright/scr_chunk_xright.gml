// on script run calculate if chunk variable is located +-2 from current chunk, then place 3 chunks ahead on opposing side; leapfrog over current chunk.
function scr_chunk_xright()
{


with (obj_camera)
	{
		if chunk1x == (chunk_x-2) {chunk1x +=3}
		if chunk2x == (chunk_x-2) {chunk2x +=3}
		if chunk3x == (chunk_x-2) {chunk3x +=3}
		if chunk4x == (chunk_x-2) {chunk4x +=3}
		if chunk5x == (chunk_x-2) {chunk5x +=3}
		if chunk6x == (chunk_x-2) {chunk6x +=3}
		if chunk7x == (chunk_x-2) {chunk7x +=3}
		if chunk8x == (chunk_x-2) {chunk8x +=3}
		if chunk9x == (chunk_x-2) {chunk9x +=3}
	}


}