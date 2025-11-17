require_relative 'addition'

RSpec.describe '#add' do
  it 'returns 0 if no digits are present' do
    expect(add("")).to eq(0)
  end
  it 'returns given number if only one digit are present' do
    expect(add("1")).to eq(1)
  end
  it 'returns sum of digits if string has comma' do
    expect(add("1,5")).to eq(6)
  end
  it 'returns sum of digits if string has new line ' do
    expect(add("1\n2,3")).to eq(6)
  end
  it 'returns sum of digits if string has any delimeter' do
    expect(add("//;\n1;2")).to eq(3)
  end
  it 'returns message with negative numbers if string has negative numbers' do
    expect(add("//;\n-1;2")).to eq("negative numbers not allowed [-1]")
  end
end