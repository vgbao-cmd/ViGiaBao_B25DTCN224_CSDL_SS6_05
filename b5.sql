/*
	phần dữ liệu được lọc ở WHERE thứ nhất dễ bị bug do
    trong SQL phần dữ liệu qua xử lý sẽ có 3 trạng thái: true, false và unknown
    khiến phần dữ liệu gần như bị loại hết khi dùng not in
*/
SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b
ON r.room_id = b.room_id
WHERE b.room_id IS NULL;