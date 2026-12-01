EXTENSION = dsm_spinlock
EXTVERSION = 1.0

MODULE_big = dsm_spinlock
OBJS = dsm_spinlock.o

DATA = dsm_spinlock--1.0.sql

TESTS = $(wildcard test/sql/*.sql)
REGRESS = $(patsubst test/sql/%.sql,%,$(TESTS))
REGRESS_OPTS = --inputdir=test --load-extension=$(EXTENSION)

PG_CONFIG ?= pg_config
PGXS := $(shell $(PG_CONFIG) --pgxs)

include $(PGXS)
