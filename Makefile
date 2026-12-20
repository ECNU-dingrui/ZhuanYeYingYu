ROOT      := $(CURDIR)
BUILD     := $(ROOT)/build

LATEXMK      ?= latexmk
LATEXMKFLAGS ?= -xelatex -cd -interaction=nonstopmode -outdir=$(BUILD)

PDFS := \
	$(BUILD)/17组-05_LiDAR_Place_Recognition_Review_2025_CN.pdf \
	$(BUILD)/71295902014-丁锐.pdf \
	$(BUILD)/17组-任务分工.pdf

.PHONY: all clean
.DEFAULT_GOAL := all

all: $(PDFS)

# 论文中文译稿
$(BUILD)/17组-05_LiDAR_Place_Recognition_Review_2025_CN.pdf: $(ROOT)/paper/main.tex
	@mkdir -p $(BUILD)
	$(LATEXMK) $(LATEXMKFLAGS) \
		-jobname="$(basename $(notdir $@))" \
		"$<"

# 组内分工
$(BUILD)/17组-任务分工.pdf: $(ROOT)/src/17-Team-Division.tex
	@mkdir -p $(BUILD)
	$(LATEXMK) $(LATEXMKFLAGS) \
		-jobname="$(basename $(notdir $@))" \
		"$<"

# 个人心得
$(BUILD)/71295902014-丁锐.pdf: $(ROOT)/src/reading-notes-en.tex
	@mkdir -p $(BUILD)
	$(LATEXMK) $(LATEXMKFLAGS) \
		-jobname="$(basename $(notdir $@))" \
		"$<"


clean:
	rm -rf $(BUILD)