package com.devthing.devthing_spring.service.user;

public class EmailTemplates {

    // ═════════════════════════════════════════════ Brand colors ═════════════════════════════════════════════
    private static final String BG      = "#0a0a0a";
    private static final String CARD    = "#111111";
    private static final String BORDER  = "#1f1f1f";
    private static final String ACCENT  = "#6EE7B7";
    private static final String TEXT1   = "#f0f0f0";
    private static final String TEXT2   = "#888888";
    private static final String DANGER  = "#ef4444";
    private static final String WARNING = "#f59e0b";

    // ═════════════════════════════════════════════ Shared layout ═════════════════════════════════════════════
    private static String wrap(String title, String body) {
        return "<!DOCTYPE html>"
                + "<html lang='en'>"
                + "<head>"
                + "<meta charset='UTF-8'>"
                + "<meta name='viewport' content='width=device-width,initial-scale=1'>"
                + "<title>" + title + "</title>"
                + "</head>"
                + "<body style='margin:0;padding:0;background:" + BG + ";font-family:\"Segoe UI\",Arial,sans-serif;'>"
                + "<table width='100%' cellpadding='0' cellspacing='0' style='background:" + BG + ";padding:40px 16px;'>"
                + "<tr><td align='center'>"
                + "<table width='100%' style='max-width:560px;border-collapse:collapse;'>"

                // Logo header
                + "<tr><td align='center' style='padding-bottom:32px;'>"
                + "<div style='display:inline-block;background:#0d0d0d;border:1px solid " + BORDER + ";border-radius:12px;padding:12px 28px;'>"
                + "<span style='font-family:\"Courier New\",Courier,monospace;font-size:22px;font-weight:700;'>"
                + "<span style='color:" + ACCENT + ";'>&lt;</span>"
                + "<span style='color:" + TEXT1 + ";'>Dev</span>"
                + "<span style='color:" + ACCENT + ";'>Thing/&gt;</span>"
                + "</span>"
                + "</div>"
                + "</td></tr>"

                // Card
                + "<tr><td style='background:" + CARD + ";border:1px solid " + BORDER + ";border-radius:16px;padding:40px 36px;'>"
                + body
                + "</td></tr>"

                // Footer
                + "<tr><td align='center' style='padding-top:28px;'>"
                + "<p style='margin:0;font-size:12px;color:" + TEXT2 + ";line-height:1.8;'>"
                + "This email was sent by <span style='color:" + ACCENT + ";'>DevThing</span>. "
                + "If you didn't request this, you can safely ignore it.<br>"
                + "&copy; 2025 DevThing. All rights reserved."
                + "</p>"
                + "</td></tr>"

                + "</table>"
                + "</td></tr></table>"
                + "</body></html>";
    }

    // ═════════════════════════════════════════════ Component helpers ═════════════════════════════════════════════

    private static String heading(String text) {
        return "<h1 style='margin:0 0 8px;font-size:22px;font-weight:700;color:" + TEXT1 + ";line-height:1.3;'>"
                + text + "</h1>";
    }

    private static String subtext(String text) {
        return "<p style='margin:0 0 28px;font-size:14px;color:" + TEXT2 + ";line-height:1.7;'>"
                + text + "</p>";
    }

    private static String divider() {
        return "<hr style='border:none;border-top:1px solid " + BORDER + ";margin:28px 0;'/>";
    }

    private static String codeBlock(String code) {
        return "<div style='background:#0d0d0d;border:1px solid " + BORDER + ";"
                + "border-left:4px solid " + ACCENT + ";border-radius:10px;"
                + "padding:24px 20px;text-align:center;margin:24px 0;'>"
                + "<p style='margin:0 0 8px;font-size:11px;letter-spacing:3px;color:" + TEXT2 + ";"
                + "text-transform:uppercase;font-family:\"Segoe UI\",Arial,sans-serif;'>Verification Code</p>"
                + "<p style='margin:0;font-family:\"Courier New\",Courier,monospace;"
                + "font-size:38px;font-weight:700;color:" + ACCENT + ";letter-spacing:12px;'>"
                + code + "</p>"
                + "</div>";
    }

    private static String alertBox(String text, String color) {
        return "<div style='background:" + color + "1a;border:1px solid " + color + "4d;"
                + "border-radius:10px;padding:14px 18px;margin:20px 0;'>"
                + "<p style='margin:0;font-size:13px;color:" + color + ";line-height:1.6;'>"
                + text + "</p>"
                + "</div>";
    }

    private static String infoTable(String[][] rows) {
        StringBuilder sb = new StringBuilder();
        sb.append("<table width='100%' cellpadding='0' cellspacing='0' "
                + "style='background:#0d0d0d;border:1px solid " + BORDER + ";"
                + "border-radius:10px;padding:4px 20px;margin:24px 0;border-collapse:collapse;'>");
        for (int i = 0; i < rows.length; i++) {
            String borderTop = i == 0 ? "none" : "1px solid " + BORDER;
            sb.append("<tr>")
                    .append("<td style='padding:12px 0;font-size:13px;color:" + TEXT2 + ";"
                            + "width:40%;border-top:" + borderTop + ";'>").append(rows[i][0]).append("</td>")
                    .append("<td style='padding:12px 0;font-size:13px;color:" + TEXT1 + ";"
                            + "font-weight:600;border-top:" + borderTop + ";'>").append(rows[i][1]).append("</td>")
                    .append("</tr>");
        }
        sb.append("</table>");
        return sb.toString();
    }

    private static String footer(String text) {
        return "<p style='margin:0;font-size:13px;color:" + TEXT2 + ";line-height:1.8;'>"
                + text + "</p>";
    }

    // ═════════════════════════════════════════════ 1. SIGNUP — WELCOME & EMAIL VERIFICATION ═════════════════════════════════════════════

    public static String signup(String fullName, String code) {
        String body =
                heading("Welcome to DevThing")
                        + subtext("Hey <strong style='color:" + TEXT1 + ";'>" + fullName + "</strong>, "
                        + "you're almost in. Verify your email address to activate your account.")
                        + codeBlock(code)
                        + alertBox("[IMPORTANT] This code expires in 5 minutes.", WARNING)
                        + divider()
                        + footer("Once verified, you'll be able to ask questions, share knowledge, "
                        + "and connect with other developers in the DevThing community.");

        return wrap("Verify your DevThing account", body);
    }

    // ═════════════════════════════════════════════ 2. RESEND VERIFICATION ═════════════════════════════════════════════

    public static String resendVerification(String fullName, String code) {
        String body =
                heading("New Verification Code")
                        + subtext("Hey <strong style='color:" + TEXT1 + ";'>" + fullName + "</strong>, "
                        + "here is your new verification code as requested.")
                        + codeBlock(code)
                        + alertBox("[IMPORTANT] This code expires in 5 minutes. Previous codes are now invalid.", WARNING)
                        + divider()
                        + footer("If you keep having trouble, check your spam folder or contact DevThing support.");

        return wrap("New DevThing verification code", body);
    }

    // ═════════════════════════════════════════════ 3. FORGOT PASSWORD — RESET OTP ═════════════════════════════════════════════

    public static String forgotPassword(String fullName, String code) {
        String body =
                heading("Reset Your Password")
                        + subtext("Hey <strong style='color:" + TEXT1 + ";'>" + fullName + "</strong>, "
                        + "we received a request to reset your DevThing password. "
                        + "Use the code below to proceed.")
                        + codeBlock(code)
                        + alertBox("[IMPORTANT] This code expires in 5 minutes. "
                        + "If you did not request a password reset, please ignore this email.", WARNING)
                        + divider()
                        + footer("For your security, this code can only be used once. "
                        + "If you need a new code, go back to the forgot password screen and request another.");

        return wrap("Reset your DevThing password", body);
    }

    // ═════════════════════════════════════════════ 4. PASSWORD CHANGED CONFIRMATION ═════════════════════════════════════════════

    public static String passwordChanged(String fullName) {
        String body =
                heading("Password Changed Successfully")
                        + subtext("Hey <strong style='color:" + TEXT1 + ";'>" + fullName + "</strong>, "
                        + "your DevThing account password was just updated.")
                        + infoTable(new String[][]{
                        {"Changed at", "Just now"},
                        {"Status",     "Secured"}
                })
                        + alertBox("[SECURITY] If you did not make this change, "
                        + "secure your account immediately by resetting your password.", DANGER)
                        + divider()
                        + footer("If this was you, no further action is needed. Your account is safe and secure.");

        return wrap("Your DevThing password was changed", body);
    }

    // ═════════════════════════════════════════════ 5. CHANGE EMAIL — VERIFY NEW ADDRESS ═════════════════════════════════════════════

    public static String changeEmail(String fullName, String newEmail, String code) {
        String body =
                heading("Verify Your New Email")
                        + subtext("Hey <strong style='color:" + TEXT1 + ";'>" + fullName + "</strong>, "
                        + "you requested to change your DevThing email address. "
                        + "Enter the code below to confirm.")
                        + infoTable(new String[][]{
                        {"New email", newEmail}
                })
                        + codeBlock(code)
                        + alertBox("[IMPORTANT] This code expires in 5 minutes. "
                        + "Your current email remains active until verified.", WARNING)
                        + divider()
                        + footer("If you did not request this change, your account may be at risk. "
                        + "Please change your password immediately.");

        return wrap("Verify your new DevThing email", body);
    }

    // ═════════════════════════════════════════════ 6. ACCOUNT DEACTIVATED ═════════════════════════════════════════════

    public static String accountDeactivated(String fullName) {
        String body =
                heading("Account Deactivated")
                        + subtext("Hey <strong style='color:" + TEXT1 + ";'>" + fullName + "</strong>, "
                        + "your DevThing account has been temporarily deactivated as requested.")
                        + infoTable(new String[][]{
                        {"Status",     "Deactivated"},
                        {"Your data",  "Preserved"},
                        {"Reactivate", "Log in with your credentials"}
                })
                        + alertBox("[INFO] Your account data is preserved. "
                        + "You can reactivate anytime by logging in with your email and password.", ACCENT)
                        + divider()
                        + footer("We are sorry to see you go. If this was a mistake or you change your mind, "
                        + "simply log back in to reactivate your account.");

        return wrap("Your DevThing account has been deactivated", body);
    }

    // ═════════════════════════════════════════════ 7. ACCOUNT DELETED ═════════════════════════════════════════════

    public static String accountDeleted(String fullName) {
        String body =
                heading("Account Permanently Deleted")
                        + subtext("Hey <strong style='color:" + TEXT1 + ";'>" + fullName + "</strong>, "
                        + "your DevThing account and all associated data have been permanently deleted.")
                        + infoTable(new String[][]{
                        {"Status",   "Permanently deleted"},
                        {"Data",     "Removed from all systems"},
                        {"Recovery", "Not possible"}
                })
                        + alertBox("[WARNING] This action is irreversible. "
                        + "All your questions, answers, and profile data have been removed.", DANGER)
                        + divider()
                        + footer("Thank you for being part of the DevThing community. "
                        + "If you ever want to return, you are always welcome to create a new account.");

        return wrap("Your DevThing account has been deleted", body);
    }
}