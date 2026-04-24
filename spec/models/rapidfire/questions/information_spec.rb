require 'spec_helper'

describe Rapidfire::Questions::Information do
  describe 'Validations' do
    it { is_expected.to validate_presence_of(:survey) }
    it { is_expected.to validate_presence_of(:question_text) }
  end

  describe 'Associations' do
    it { is_expected.to belong_to(:survey) }
  end

  describe 'type' do
    subject { described_class.new }

    it 'ist ein Single-Table-Inheritance-Nachkomme von Rapidfire::Question' do
      expect(described_class.superclass).to eq(Rapidfire::Question)
    end

    it 'antwortet nicht auf Answer-Validierungen (Info-Blocks erfassen keine Antworten)' do
      question = FactoryGirl.create(:q_information)
      answer = FactoryGirl.build(:answer, question: question, answer_text: nil)

      answer.valid?

      expect(answer.errors[:answer_text]).to be_empty
    end
  end
end
