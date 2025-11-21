import mysql from 'mysql2/promise';

export const db = mysql.createPool({
    host: 'bvrqbanfhhjgdvhwmger-mysql.services.clever-cloud.com',
    user: 'uml6bifumnwxwuq6',
    password: 'IE8QP6JpEY46taUeQMrQ',
    database: 'bvrqbanfhhjgdvhwmger',
    port: 3306
});
