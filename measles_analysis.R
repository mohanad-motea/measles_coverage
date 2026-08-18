measles1 <- read.csv('MCV1.csv')
measles2 <- read.csv('MCV2.csv')

# استعراض أسماء الأعمدة وهيكل الجدول الأول (MCV1)
str(measles1)

# استعراض أسماء الأعمدة وهيكل الجدول الثاني (MCV2)
str(measles2)

# معاينة أول 6 صفوف من كل جدول
head(measles1)
head(measles2)

# تحويل جدول MCV1
mcv1_long <- measles1 %>%
  pivot_longer(
    cols = starts_with("X"),
    names_to = "Year",
    values_to = "mcv1_coverage"
  ) %>%
  mutate(Year = as.numeric(gsub("X", "", Year)))

# تحويل جدول MCV2
mcv2_long <- measles2 %>%
  pivot_longer(
    cols = starts_with("X"),
    names_to = "Year",
    values_to = "mcv2_coverage"
  ) %>%
  mutate(Year = as.numeric(gsub("X", "", Year)))

#دمج الجداول
measles_combined <- full_join(mcv1_long,mcv2_long, by = c("Country", "Year"))

# الجدول النهائي بعد الدمج
head(measles_combined)

# الفرق بين اللقاحات
measles_clean <- measles_combined %>%
  mutate(drop_out_gap = mcv1_coverage - mcv2_coverage)

# التاكد من تواجد العمود الخاص بالفرق بين اللقاحات
head(measles_clean)

# استبدال البيانات الفارغة برقم 0
measles_clean[is.na(measles_clean)] <- 0

# اصدار الملف النهائي
write.csv(measles_clean, "measles_coverage_clean.csv", row.names = FALSE)
