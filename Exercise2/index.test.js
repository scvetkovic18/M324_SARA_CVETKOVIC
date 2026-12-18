import { sum } from './index.js'
import assert from 'node:assert/strict'
import { describe, it } from 'node:test'

describe('sum', () => {
  it('should add 1 + 2 to equal 3', () => {
    assert.equal(sum(1, 2), 3)
  })
})
