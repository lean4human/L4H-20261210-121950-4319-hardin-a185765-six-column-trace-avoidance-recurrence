-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA185765Recurrence

open D5.S3.Combinatorics.TraceAvoidingArrays

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, HardinA185765Recurrence.claim,
    hardinA185765Count, HardinA185765Transfer.a,
    hardinA185765Admissible, HardinA185765Transfer.Admissible,
    hardinA185765BlockTrace, HardinA185765Transfer.blockTrace]
    using HardinA185765Recurrence.result
