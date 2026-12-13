require "interactor"

class CreateUser
  include Interactor

  before :record_start
  before do
  end

  after :record_finish
  after do
  end

  around :wrap_call
  around do |interactor|
    interactor.call
  end

  def call
    context[:created] = true
  end

  def rollback
    context[:rolled_back] = true
  end

  private

  def record_start
    context[:started] = true
  end

  def record_finish
    context[:finished] = true
  end

  def wrap_call(interactor)
    interactor.call
  end
end

class FailingStep
  include Interactor

  def call
    context.fail!(error: "failed")
  end
end

class OnboardUser
  include Interactor::Organizer

  organize CreateUser, FailingStep
  organize [CreateUser, FailingStep]
end

result = CreateUser.call(name: "Alice")
result.success?
result.failure?
result.rollback!
result.deconstruct_keys([:name, :success, :failure])
result.deconstruct_keys(nil)

CreateUser.call({ name: "Bob" })
CreateUser.call(result)
CreateUser.call

CreateUser.call!(name: "Alice")
CreateUser.call!({ name: "Bob" })
CreateUser.call!(result)
CreateUser.call!

interactor = CreateUser.new
interactor.run
interactor.run!
interactor.context

ctx = Interactor::Context.build(name: "Dave")
Interactor::Context.build(ctx)
Interactor::Context.build({ name: "Eve" })
Interactor::Context.build

begin
  ctx.fail!(message: "boom")
rescue Interactor::Failure => e
  e.context
end

Interactor::Failure.new
Interactor::Failure.new(ctx)

CreateUser.before_hooks
CreateUser.after_hooks
CreateUser.around_hooks

OnboardUser.organized
OnboardUser.call(name: "Alice")
OnboardUser.call!(name: "Alice")
