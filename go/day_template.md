package dayN

import (
	reader "aocMain/aocCommon/go/readers"
)

type DayN struct {
	reader *reader.Reader
}

const (
	NUM_IDS = 3
)

func NewDayN(inputFileName string) *DayN {
	reader, err := reader.NewReader(inputFileName)
	if err != nil {
		return nil
	}
	return &DayN{
		reader: reader,
	}
}

func (d *DayN) RunPart1() {
}

func (d *DayN) RunPart2() {
}
