output_dir <- file.path("outputs")
processed_dir <- file.path("data", "processed")
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)
dir.create(processed_dir, showWarnings = FALSE, recursive = TRUE)

set.seed(123)
n <- 150
sigma <- sqrt(9)
z_value <- qnorm(0.975, mean = 0, sd = 1)
replications <- 100
true_mean <- 4

# Executa a simulacao e registra a media amostral e o intervalo de cada repeticao.
sample_means <- numeric(replications)
lower_limits <- numeric(replications)
upper_limits <- numeric(replications)

for (i in seq_len(replications)) {
  sample_values <- rnorm(n, mean = true_mean, sd = sigma)
  sample_means[[i]] <- mean(sample_values)
  lower_limits[[i]] <- sample_means[[i]] - (z_value * (sigma / sqrt(n)))
  upper_limits[[i]] <- sample_means[[i]] + (z_value * (sigma / sqrt(n)))
}

base_ex1 <- data.frame(
  sample_id = seq_len(replications),
  sample_mean = sample_means,
  lower_limit = lower_limits,
  upper_limit = upper_limits,
  contains_true_mean = lower_limits <= true_mean & upper_limits >= true_mean
)

# Mantem uma versao tabular simples para analise posterior ou exportacao.
write.csv(base_ex1, file.path(processed_dir, "base_ex1.csv"), row.names = FALSE)

if (requireNamespace("openxlsx", quietly = TRUE)) {
  openxlsx::write.xlsx(base_ex1, file.path(processed_dir, "base_ex1.xlsx"))
}

coverage_count <- sum(base_ex1$contains_true_mean)
coverage_percent <- (coverage_count / replications) * 100

# O grafico usa cor para diferenciar intervalos que cobrem ou nao a media real.
png(file.path(output_dir, "graf_ex1.png"), width = 1200, height = 700)
plot(base_ex1$sample_id, base_ex1$sample_mean,
     ylim = range(c(base_ex1$lower_limit, base_ex1$upper_limit)),
     pch = 19, col = ifelse(base_ex1$contains_true_mean, "darkgreen", "firebrick"),
     xlab = "Amostra", ylab = "Intervalo de confianca",
     main = "Exercicio 1: intervalos de confianca de 95%")
segments(base_ex1$sample_id, base_ex1$lower_limit,
         base_ex1$sample_id, base_ex1$upper_limit,
         col = ifelse(base_ex1$contains_true_mean, "darkgreen", "firebrick"))
abline(h = true_mean, col = "navy", lwd = 2, lty = 2)
dev.off()

summary_lines <- c(
  "Projeto: Simulacao de Intervalos de Confianca Ex1",
  paste("Media verdadeira:", true_mean),
  paste("Amostras simuladas:", replications),
  paste("Intervalos que contem a media:", coverage_count),
  paste("Cobertura percentual:", round(coverage_percent, 2), "%")
)

# Resume o resultado final em texto para consulta rapida no repositorio.
writeLines(summary_lines, file.path(output_dir, "resumo_ex1.txt"))
message("Arquivos gerados em: ", normalizePath(output_dir, winslash = "/"))
