package com.internship.util;

import org.mindrot.jbcrypt.BCrypt;


public class PasswordUtil {

    private PasswordUtil() {
    }


    public static String hashPassword(String plainPassword) {
        return BCrypt.hashpw(plainPassword, BCrypt.gensalt(12));
    }

    public static boolean checkPassword(String plainPassword, String hashedPassword) {
        try {
            return BCrypt.checkpw(plainPassword, hashedPassword);
        } catch (IllegalArgumentException e) {
            // Hash was null/malformed - treat as non-match rather than crashing.
            return false;
        }
    }
}
