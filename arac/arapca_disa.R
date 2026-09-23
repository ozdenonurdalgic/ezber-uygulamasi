# kuran_arapca.rds → arapca.txt (sure|ayet|metin, Uthmânî). veri_uret.py bunu okur.
d <- readRDS("../../kuran-not-uygulamasi/data/kuran_arapca.rds")
con <- file("arapca.txt", encoding = "UTF-8")
writeLines(paste(d$sure, d$ayet, d$metin, sep = "|"), con)
close(con)
