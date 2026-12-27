.PHONY: all pdf clean distclean sync-figures

ANALYSIS_PLOTS ?= ../cheasax_analysis/results/plots

all: pdf

pdf: main.pdf

main.pdf: main.tex references.bib $(wildcard sections/*.tex)
	@if command -v latexmk >/dev/null 2>&1; then \
		latexmk -pdf -interaction=nonstopmode main.tex; \
	else \
		pdflatex -interaction=nonstopmode main.tex && \
		bibtex main && \
		pdflatex -interaction=nonstopmode main.tex && \
		pdflatex -interaction=nonstopmode main.tex; \
	fi

sync-figures:
	@for f in \
		fig1_fortran_vs_jax_2d_contours.png \
		fig2_hmode_profiles_and_convergence.png \
		fig3_speed_and_batch_scaling.png \
		fig4_torax_coupled_trajectories.png \
		fig5_torax_speed_and_accuracy.png \
		fig6_all_6_scenarios_summary.png \
		fig9_3way_contours_and_q.png \
		fig10_3way_pareto.png; do \
		if [ -f "$(ANALYSIS_PLOTS)/$$f" ]; then \
			cp "$(ANALYSIS_PLOTS)/$$f" figures/; \
		fi; \
	done
	@echo "Synced available figures from $(ANALYSIS_PLOTS)"

clean:
	rm -f *.aux *.bbl *.blg *.fdb_latexmk *.fls *.log *.out *.synctex.gz *.toc

distclean: clean
	rm -f main.pdf
