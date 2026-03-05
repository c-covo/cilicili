package com.easylive.utils;

import lombok.extern.slf4j.Slf4j;
import javax.servlet.http.HttpServletRequest;
import java.net.InetAddress;
import java.net.UnknownHostException;

@Slf4j
public class IpUtil {

    public static String getIpAddr(HttpServletRequest request) {
        String ipAddress = null;

        // 多级代理优先级处理
        String[] headerCandidates = {
                "X-Forwarded-For",
                "Proxy-Client-IP",
                "WL-Proxy-Client-IP",
                "HTTP_CLIENT_IP",
                "HTTP_X_FORWARDED_FOR"
        };

        for (String header : headerCandidates) {
            ipAddress = request.getHeader(header);
            if (isValidIp(ipAddress)) break;
        }

        // 直接连接或代理头无效时的兜底处理
        if (!isValidIp(ipAddress)) {
            ipAddress = request.getRemoteAddr();
            // 处理IPv6本地回环地址
            if ("0:0:0:0:0:0:0:1".equals(ipAddress)) {
                ipAddress = "127.0.0.1";
            }
        }

        // 本地回环地址优化逻辑
        if (ipAddress.equals("127.0.0.1")) {
            try {
                ipAddress = InetAddress.getLocalHost().getHostAddress();
            } catch (UnknownHostException e) {
                log.error("获取本机IP异常", e);
            }
        }

        // 多IP截取第一个有效IP
        if (ipAddress != null && ipAddress.indexOf(",") > 0) {
            ipAddress = ipAddress.split(",")[0].trim();
        }

        return ipAddress;
    }

    private static boolean isValidIp(String ip) {
        return ip != null && ip.length() != 0
                && !"unknown".equalsIgnoreCase(ip);
    }
}