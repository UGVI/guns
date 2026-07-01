package cn.stylefeng.roses.kernel.rule.date;

import cn.hutool.core.util.StrUtil;

import java.text.FieldPosition;
import java.text.ParsePosition;
import java.text.SimpleDateFormat;
import java.time.*;
import java.time.format.DateTimeFormatter;
import java.util.Date;
import java.util.TimeZone;

/**
 * 支持多种格式的日期格式转化（线程安全，基于 {@link DateTimeFormatter}）
 *
 * @author fengshuonan
 * @since 2024/4/30 13:39
 */
public class CustomDateFormat extends SimpleDateFormat {

    private static final DateTimeFormatter FORMAT_YYYY_MM = DateTimeFormatter.ofPattern("yyyy-MM");
    private static final DateTimeFormatter FORMAT_YYYY_MM_DD = DateTimeFormatter.ofPattern("yyyy-MM-dd");
    private static final DateTimeFormatter FORMAT_YYYY_MM_DD_HH_MM = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");
    private static final DateTimeFormatter FORMAT_YYYY_MM_DD_HH_MM_SS = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
    private static final DateTimeFormatter FORMAT_YYYY_MM_DD_HH_MM_SS_SSS = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss.SSS");

    private static final String YYYY_MM = "^\\d{4}-\\d{1,2}$";
    private static final String YYYY_MM_DD = "^\\d{4}-\\d{1,2}-\\d{1,2}$";
    private static final String YYYY_MM_DD_HH_MM = "^\\d{4}-\\d{1,2}-\\d{1,2} \\d{1,2}:\\d{1,2}$";
    private static final String YYYY_MM_DD_HH_MM_SS = "^\\d{4}-\\d{1,2}-\\d{1,2} \\d{1,2}:\\d{1,2}:\\d{1,2}$";
    private static final String YYYY_MM_DD_HH_MM_SS_SSS = "^\\d{4}-\\d{1,2}-\\d{1,2} \\d{1,2}:\\d{1,2}:\\d{1,2}\\.\\d{3}$";

    private ZoneId zoneId = ZoneId.systemDefault();

    public CustomDateFormat() {
        super("yyyy-MM-dd HH:mm:ss");
        this.zoneId = getTimeZone().toZoneId();
    }

    @Override
    public void setTimeZone(TimeZone zone) {
        super.setTimeZone(zone);
        this.zoneId = zone.toZoneId();
    }

    @Override
    public StringBuffer format(Date date, StringBuffer toAppendTo, FieldPosition fieldPosition) {
        if (date == null) {
            return toAppendTo;
        }
        LocalDateTime localDateTime = LocalDateTime.ofInstant(date.toInstant(), zoneId);
        toAppendTo.append(FORMAT_YYYY_MM_DD_HH_MM_SS.format(localDateTime));
        return toAppendTo;
    }

    @Override
    public Date parse(String source, ParsePosition pos) {
        String value = source.trim();
        if (StrUtil.isBlank(value)) {
            pos.setIndex(source.length());
            return null;
        }
        try {
            Date result = doParse(value);
            pos.setIndex(source.length());
            return result;
        } catch (IllegalArgumentException ex) {
            pos.setErrorIndex(pos.getIndex());
            return null;
        }
    }

    @Override
    public Object clone() {
        CustomDateFormat clone = (CustomDateFormat) super.clone();
        clone.zoneId = this.zoneId;
        return clone;
    }

    private Date doParse(String value) {
        if (value.matches(YYYY_MM)) {
            return toDate(YearMonth.parse(value, FORMAT_YYYY_MM).atDay(1));
        }
        if (value.matches(YYYY_MM_DD)) {
            return toDate(LocalDate.parse(value, FORMAT_YYYY_MM_DD));
        }
        if (value.matches(YYYY_MM_DD_HH_MM)) {
            return toDate(LocalDateTime.parse(value, FORMAT_YYYY_MM_DD_HH_MM));
        }
        if (value.matches(YYYY_MM_DD_HH_MM_SS)) {
            return toDate(LocalDateTime.parse(value, FORMAT_YYYY_MM_DD_HH_MM_SS));
        }
        if (value.matches(YYYY_MM_DD_HH_MM_SS_SSS)) {
            return toDate(LocalDateTime.parse(value, FORMAT_YYYY_MM_DD_HH_MM_SS_SSS));
        }
        throw new IllegalArgumentException("Invalid datetime value " + value);
    }

    private Date toDate(LocalDate localDate) {
        return toDate(localDate.atStartOfDay());
    }

    private Date toDate(LocalDateTime localDateTime) {
        Instant instant = localDateTime.atZone(zoneId).toInstant();
        return Date.from(instant);
    }

}