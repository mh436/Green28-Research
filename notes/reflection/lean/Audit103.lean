import Dice103

/- Public statements first, followed by all named project declarations. -/
#check G103.integer_labels
#print axioms G103.integer_labels
#check G103.type_I
#print axioms G103.type_I
#check G103.no_binary_product
#print axioms G103.no_binary_product
#check G103.three_light
#print axioms G103.three_light
#check G103.Algebra.ruled_out
#print axioms G103.Algebra.ruled_out
#check G103.Algebra.three_only
#print axioms G103.Algebra.three_only
#print G103.Poly.Bits
#print G103.Poly.liftR
#print G103.Poly.Binary
#print G103.sumWeight
#check G103.Poly.mass_eq
#print axioms G103.Poly.mass_eq
#check G103.Poly.positive_card
#print axioms G103.Poly.positive_card
#check G103.Poly.size_u
#print axioms G103.Poly.size_u
#check G103.Poly.dominates
#print axioms G103.Poly.dominates
#check G103.Poly.good
#print axioms G103.Poly.good
#check G103.Poly.array
#print axioms G103.Poly.array
#check G103.Algebra.degrees_spec
#print axioms G103.Algebra.degrees_spec
#check G103.Algebra.total_nonneg
#print axioms G103.Algebra.total_nonneg
#check G103.Algebra.balE2
#print axioms G103.Algebra.balE2
#check G103.Algebra.balE3
#print axioms G103.Algebra.balE3
#check G103.Algebra.balD4
#print axioms G103.Algebra.balD4
#check G103.Algebra.balD6
#print axioms G103.Algebra.balD6
#check G103.Algebra.balD9
#print axioms G103.Algebra.balD9
#check G103.Algebra.balU4
#print axioms G103.Algebra.balU4
#check G103.Algebra.balU5
#print axioms G103.Algebra.balU5
#check G103.Algebra.balU6
#print axioms G103.Algebra.balU6
#check G103.Algebra.balU7
#print axioms G103.Algebra.balU7
#check G103.Poly.cell
#print axioms G103.Poly.cell
#check G103.Poly.conv
#print axioms G103.Poly.conv
#check G103.Poly.pos_conv
#print axioms G103.Poly.pos_conv
#check G103.Poly.flipped_cap
#print axioms G103.Poly.flipped_cap
#check G103.Algebra.obstruction
#print axioms G103.Algebra.obstruction
#check G103.Algebra.high_slope
#print axioms G103.Algebra.high_slope
#check G103.Poly.pow_flip
#print axioms G103.Poly.pow_flip
#check G103.Poly.valid_deg
#print axioms G103.Poly.valid_deg
#check G103.Poly.mono_degree
#print axioms G103.Poly.mono_degree
#check G103.Poly.mono_flip
#print axioms G103.Poly.mono_flip
#check G103.Poly.mono_prod
#print axioms G103.Poly.mono_prod
#check G103.Poly.Split.w_eq
#print axioms G103.Poly.Split.w_eq
#check G103.Poly.Split.bounded
#print axioms G103.Poly.Split.bounded
#check G103.Poly.Split.gram
#print axioms G103.Poly.Split.gram
#check G103.Poly.Split.vec
#print axioms G103.Poly.Split.vec
#check G103.Cone.safe
#print axioms G103.Cone.safe
#check G103.Cone.va
#print axioms G103.Cone.va
#check G103.Cone.vd
#print axioms G103.Cone.vd
#check G103.Strip.safe0
#print axioms G103.Strip.safe0
#check G103.Strip.safe
#print axioms G103.Strip.safe
#check G103.cubic_incr
#print axioms G103.cubic_incr
#check G103.isolate
#print axioms G103.isolate
#check G103.K.v_zero
#print axioms G103.K.v_zero
#check G103.K.v_one
#print axioms G103.K.v_one
#check G103.K.v_root
#print axioms G103.K.v_root
#check G103.K.v_inv
#print axioms G103.K.v_inv
#check G103.K.v_ofZ
#print axioms G103.K.v_ofZ
#check G103.K.v_plus
#print axioms G103.K.v_plus
#check G103.K.v_sub
#print axioms G103.K.v_sub
#check G103.K.v_neg
#print axioms G103.K.v_neg
#check G103.K.v_times
#print axioms G103.K.v_times
#check G103.K.ofZero
#print axioms G103.K.ofZero
#check G103.K.bounds
#print axioms G103.K.bounds
#check G103.K.loSpec
#print axioms G103.K.loSpec
#check G103.K.cert
#print axioms G103.K.cert
#check G103.K.certPos
#print axioms G103.K.certPos
#check G103.Poly.lift_coeff
#print axioms G103.Poly.lift_coeff
#check G103.Poly.norm_mul
#print axioms G103.Poly.norm_mul
#check G103.Poly.norm_monic
#print axioms G103.Poly.norm_monic
#check G103.Poly.break_dvd
#print axioms G103.Poly.break_dvd
#check G103.Poly.key_equation
#print axioms G103.Poly.key_equation
#check G103.Poly.norm_dvd
#print axioms G103.Poly.norm_dvd
#check G103.Algebra.edge_D4_0
#print axioms G103.Algebra.edge_D4_0
#check G103.Algebra.edge_D4_1
#print axioms G103.Algebra.edge_D4_1
#check G103.Algebra.edge_D6_0
#print axioms G103.Algebra.edge_D6_0
#check G103.Algebra.edge_D6_1
#print axioms G103.Algebra.edge_D6_1
#check G103.Algebra.edge_D9_0
#print axioms G103.Algebra.edge_D9_0
#check G103.Algebra.edge_D9_1
#print axioms G103.Algebra.edge_D9_1
#check G103.Algebra.edge_E2_0
#print axioms G103.Algebra.edge_E2_0
#check G103.Algebra.edge_E2_1
#print axioms G103.Algebra.edge_E2_1
#check G103.Algebra.edge_E3_0
#print axioms G103.Algebra.edge_E3_0
#check G103.Algebra.edge_E3_1
#print axioms G103.Algebra.edge_E3_1
#check G103.Algebra.edge_U4_0
#print axioms G103.Algebra.edge_U4_0
#check G103.Algebra.edge_U4_1
#print axioms G103.Algebra.edge_U4_1
#check G103.Algebra.edge_U5_0
#print axioms G103.Algebra.edge_U5_0
#check G103.Algebra.edge_U5_1
#print axioms G103.Algebra.edge_U5_1
#check G103.Algebra.edge_U6_0
#print axioms G103.Algebra.edge_U6_0
#check G103.Algebra.edge_U6_1
#print axioms G103.Algebra.edge_U6_1
#check G103.Algebra.edge_U7_1
#print axioms G103.Algebra.edge_U7_1
#check G103.Label.read_q
#print axioms G103.Label.read_q
#check G103.Label.sum_conv
#print axioms G103.Label.sum_conv
#check G103.Algebra.face_D4_0
#print axioms G103.Algebra.face_D4_0
#check G103.Algebra.face_D4_1
#print axioms G103.Algebra.face_D4_1
#check G103.Algebra.face_D6_0
#print axioms G103.Algebra.face_D6_0
#check G103.Algebra.face_D6_1
#print axioms G103.Algebra.face_D6_1
#check G103.Algebra.face_D9_0
#print axioms G103.Algebra.face_D9_0
#check G103.Algebra.face_D9_1
#print axioms G103.Algebra.face_D9_1
#check G103.Algebra.face_E2_0
#print axioms G103.Algebra.face_E2_0
#check G103.Algebra.face_E2_1
#print axioms G103.Algebra.face_E2_1
#check G103.Algebra.face_E3_0
#print axioms G103.Algebra.face_E3_0
#check G103.Algebra.face_E3_1
#print axioms G103.Algebra.face_E3_1
#check G103.Algebra.face_U4_0
#print axioms G103.Algebra.face_U4_0
#check G103.Algebra.face_U4_1
#print axioms G103.Algebra.face_U4_1
#check G103.Algebra.face_U5_0
#print axioms G103.Algebra.face_U5_0
#check G103.Algebra.face_U5_1
#print axioms G103.Algebra.face_U5_1
#check G103.Algebra.face_U6_0
#print axioms G103.Algebra.face_U6_0
#check G103.Algebra.face_U6_1
#print axioms G103.Algebra.face_U6_1
#check G103.Algebra.face_U7_0
#print axioms G103.Algebra.face_U7_0
#check G103.Algebra.face_U7_1
#print axioms G103.Algebra.face_U7_1
#check G103.Poly.mask_at
#print axioms G103.Poly.mask_at
#check G103.Poly.mask_bits
#print axioms G103.Poly.mask_bits
#check G103.Poly.mask_support
#print axioms G103.Poly.mask_support
#check G103.Poly.as_int
#print axioms G103.Poly.as_int
#check G103.Poly.from_actual
#print axioms G103.Poly.from_actual
#check G103.Algebra.lin_nil
#print axioms G103.Algebra.lin_nil
#check G103.Algebra.lin_cons
#print axioms G103.Algebra.lin_cons
#check G103.Algebra.lin_ax
#print axioms G103.Algebra.lin_ax
#check G103.Algebra.lin_comb
#print axioms G103.Algebra.lin_comb
#check G103.Algebra.qnil
#print axioms G103.Algebra.qnil
#check G103.Algebra.sq_eval
#print axioms G103.Algebra.sq_eval
#check G103.Algebra.schur_eval
#print axioms G103.Algebra.schur_eval
#check G103.Algebra.eliminate
#print axioms G103.Algebra.eliminate
#check G103.Algebra.scale_eval
#print axioms G103.Algebra.scale_eval
#check G103.Algebra.add_eval
#print axioms G103.Algebra.add_eval
#check G103.Algebra.lin_transform
#print axioms G103.Algebra.lin_transform
#check G103.Algebra.pTerm_eval
#print axioms G103.Algebra.pTerm_eval
#check G103.Algebra.gap_act
#print axioms G103.Algebra.gap_act
#check G103.Algebra.gap_ok
#print axioms G103.Algebra.gap_ok
#check G103.Algebra.weight_enter
#print axioms G103.Algebra.weight_enter
#check G103.Algebra.weight_zero
#print axioms G103.Algebra.weight_zero
#check G103.Algebra.offdiag_spec
#print axioms G103.Algebra.offdiag_spec
#check G103.Algebra.collect_spec
#print axioms G103.Algebra.collect_spec
#check G103.Algebra.lin_sum
#print axioms G103.Algebra.lin_sum
#check G103.parity
#print axioms G103.parity
#check G103.det3_even
#print axioms G103.det3_even
#check G103.det3_zero
#print axioms G103.det3_zero
#check G103.independent3
#print axioms G103.independent3
#check G103.Label.off_cast
#print axioms G103.Label.off_cast
#check G103.Label.off_cancel
#print axioms G103.Label.off_cancel
#check G103.Label.off_inj
#print axioms G103.Label.off_inj
#check G103.Label.count
#print axioms G103.Label.count
#check G103.Label.at_label
#print axioms G103.Label.at_label
#check G103.Label.first_mask
#print axioms G103.Label.first_mask
#check G103.Label.deg_mask
#print axioms G103.Label.deg_mask
#check G103.Label.below
#print axioms G103.Label.below
#check G103.Label.pal_mask
#print axioms G103.Label.pal_mask
#check G103.Algebra.realSteps_spec
#print axioms G103.Algebra.realSteps_spec
#check G103.Algebra.lit_act
#print axioms G103.Algebra.lit_act
#check G103.Algebra.extra_ok
#print axioms G103.Algebra.extra_ok
#check G103.Algebra.lit_ok
#print axioms G103.Algebra.lit_ok
#check G103.Poly.reflected_le
#print axioms G103.Poly.reflected_le
#check G103.Poly.twice
#print axioms G103.Poly.twice
#check G103.Poly.sum_coeff
#print axioms G103.Poly.sum_coeff
#check G103.Poly.eval_flip
#print axioms G103.Poly.eval_flip
#check G103.Poly.scalar
#print axioms G103.Poly.scalar
#check G103.Poly.flip_autocorr
#print axioms G103.Poly.flip_autocorr
#check G103.Poly.flip_bits
#print axioms G103.Poly.flip_bits
#check G103.Poly.pair_unique
#print axioms G103.Poly.pair_unique
#check G103.Algebra.mix_eq
#print axioms G103.Algebra.mix_eq
#check G103.Algebra.negmix
#print axioms G103.Algebra.negmix
#check G103.Algebra.negAt
#print axioms G103.Algebra.negAt
#check G103.Algebra.at22
#print axioms G103.Algebra.at22
#check G103.Algebra.at23
#print axioms G103.Algebra.at23
#check G103.Algebra.at33
#print axioms G103.Algebra.at33
#check G103.Algebra.at43
#print axioms G103.Algebra.at43
#check G103.Algebra.at53
#print axioms G103.Algebra.at53
#check G103.Algebra.at63
#print axioms G103.Algebra.at63
#check G103.Algebra.at73
#print axioms G103.Algebra.at73
#check G103.Algebra.at83
#print axioms G103.Algebra.at83
#check G103.Algebra.neg45
#print axioms G103.Algebra.neg45
#check G103.Algebra.neg56
#print axioms G103.Algebra.neg56
#check G103.Algebra.neg67
#print axioms G103.Algebra.neg67
#check G103.Algebra.neg7plus
#print axioms G103.Algebra.neg7plus
#check G103.Algebra.neg9plus
#print axioms G103.Algebra.neg9plus
#check G103.Poly.triple_cap
#print axioms G103.Poly.triple_cap
#check G103.Algebra.block_bounded
#print axioms G103.Algebra.block_bounded
#check G103.Algebra.block_free
#print axioms G103.Algebra.block_free
#check G103.Algebra.panel_eq
#print axioms G103.Algebra.panel_eq
#check G103.Algebra.panel_ok
#print axioms G103.Algebra.panel_ok
#check G103.Algebra.tile_ok
#print axioms G103.Algebra.tile_ok
#check G103.Algebra.edge_70
#print axioms G103.Algebra.edge_70
#check G103.Algebra.cross_eval
#print axioms G103.Algebra.cross_eval
#check G103.Algebra.pull_eval
#print axioms G103.Algebra.pull_eval
#check G103.Algebra.lval_spec
#print axioms G103.Algebra.lval_spec
#check G103.Algebra.zz_spec
#print axioms G103.Algebra.zz_spec
#check G103.Poly.reading
#print axioms G103.Poly.reading
#check G103.Poly.Split.read_y
#print axioms G103.Poly.Split.read_y
#check G103.Poly.Split.read_w
#print axioms G103.Poly.Split.read_w
#check G103.Algebra.project_spec
#print axioms G103.Algebra.project_spec
#check G103.Algebra.pass
#print axioms G103.Algebra.pass
#check G103.Algebra.passE2
#print axioms G103.Algebra.passE2
#check G103.Algebra.passE3
#print axioms G103.Algebra.passE3
#check G103.Algebra.passD4
#print axioms G103.Algebra.passD4
#check G103.Algebra.passD6
#print axioms G103.Algebra.passD6
#check G103.Algebra.passD9
#print axioms G103.Algebra.passD9
#check G103.Algebra.passU4
#print axioms G103.Algebra.passU4
#check G103.Algebra.passU5
#print axioms G103.Algebra.passU5
#check G103.Algebra.passU6
#print axioms G103.Algebra.passU6
#check G103.Algebra.passU7
#print axioms G103.Algebra.passU7
#check G103.Poly.pal_factor
#print axioms G103.Poly.pal_factor
#check G103.Poly.remove
#print axioms G103.Poly.remove
#check G103.Poly.split_exists
#print axioms G103.Poly.split_exists
#check G103.Algebra.ray_spec
#print axioms G103.Algebra.ray_spec
#check G103.Algebra.step_spec
#print axioms G103.Algebra.step_spec
#check G103.Algebra.sweep_spec
#print axioms G103.Algebra.sweep_spec
#check G103.Poly.sum_bits
#print axioms G103.Poly.sum_bits
#check G103.Poly.norm_flip
#print axioms G103.Poly.norm_flip
#check G103.Poly.norm_deg
#print axioms G103.Poly.norm_deg
#check G103.Poly.factored
#print axioms G103.Poly.factored
#check G103.Poly.Split.scaled
#print axioms G103.Poly.Split.scaled
#check G103.Poly.Split.row_c
#print axioms G103.Poly.Split.row_c
#check G103.Poly.Split.row_h
#print axioms G103.Poly.Split.row_h
#check G103.Poly.Split.sum_cols
#print axioms G103.Poly.Split.sum_cols
#check G103.mask_le
#print axioms G103.mask_le
#check G103.Algebra.degrees
#print axioms G103.Algebra.degrees
#check G103.Algebra.mon
#print axioms G103.Algebra.mon
#check G103.Algebra.powers
#print axioms G103.Algebra.powers
#check G103.Algebra.balanced
#print axioms G103.Algebra.balanced
#check G103.Poly.cells
#print axioms G103.Poly.cells
#check G103.Algebra.ArrayProof
#print axioms G103.Algebra.ArrayProof
#check G103.Poly.mono
#print axioms G103.Poly.mono
#check G103.Poly.Split.R
#print axioms G103.Poly.Split.R
#check G103.Poly.Split.W
#print axioms G103.Poly.Split.W
#check G103.Poly.Split.width
#print axioms G103.Poly.Split.width
#check G103.Poly.Split.column
#print axioms G103.Poly.Split.column
#check G103.Poly.Split.entry
#print axioms G103.Poly.Split.entry
#check G103.Poly.Split.base
#print axioms G103.Poly.Split.base
#check G103.Poly.Split.ten
#print axioms G103.Poly.Split.ten
#check G103.Cone
#print axioms G103.Cone
#check G103.Cone.val
#print axioms G103.Cone.val
#check G103.Cone.good
#print axioms G103.Cone.good
#check G103.Cone.add
#print axioms G103.Cone.add
#check G103.Cone.dbl
#print axioms G103.Cone.dbl
#check G103.Strip
#print axioms G103.Strip
#check G103.Strip.val
#print axioms G103.Strip.val
#check G103.Strip.mid
#print axioms G103.Strip.mid
#check G103.Strip.left
#print axioms G103.Strip.left
#check G103.Strip.right
#print axioms G103.Strip.right
#check G103.Strip.trivialOK
#print axioms G103.Strip.trivialOK
#check G103.Strip.good
#print axioms G103.Strip.good
#check G103.Root
#print axioms G103.Root
#check G103.scale
#print axioms G103.scale
#check G103.lower
#print axioms G103.lower
#check G103.upper
#print axioms G103.upper
#check G103.K
#print axioms G103.K
#check G103.K.zero
#print axioms G103.K.zero
#check G103.K.one
#print axioms G103.K.one
#check G103.K.root
#print axioms G103.K.root
#check G103.K.inv
#print axioms G103.K.inv
#check G103.K.ofZ
#print axioms G103.K.ofZ
#check G103.K.plus
#print axioms G103.K.plus
#check G103.K.sub
#print axioms G103.K.sub
#check G103.K.neg
#print axioms G103.K.neg
#check G103.K.times
#print axioms G103.K.times
#check G103.K.val
#print axioms G103.K.val
#check G103.K.loAt
#print axioms G103.K.loAt
#check G103.K.low
#print axioms G103.K.low
#check G103.K.ok
#print axioms G103.K.ok
#check G103.K.pos
#print axioms G103.K.pos
#check G103.K.isZero
#print axioms G103.K.isZero
#check G103.Data.E2
#print axioms G103.Data.E2
#check G103.Data.E3
#print axioms G103.Data.E3
#check G103.Data.D4
#print axioms G103.Data.D4
#check G103.Data.D6
#print axioms G103.Data.D6
#check G103.Data.D9
#print axioms G103.Data.D9
#check G103.Data.U4
#print axioms G103.Data.U4
#check G103.Data.U5
#print axioms G103.Data.U5
#check G103.Data.U6
#print axioms G103.Data.U6
#check G103.Data.U7
#print axioms G103.Data.U7
#check G103.sumWeight
#print axioms G103.sumWeight
#check G103.Poly.liftR
#print axioms G103.Poly.liftR
#check G103.Poly.N
#print axioms G103.Poly.N
#check G103.Poly.K2
#print axioms G103.Poly.K2
#check G103.Label.encoding
#print axioms G103.Label.encoding
#check G103.Label.readAt
#print axioms G103.Label.readAt
#check G103.Poly.mask
#print axioms G103.Poly.mask
#check G103.Poly.Binary
#print axioms G103.Poly.Binary
#check G103.Lin
#print axioms G103.Lin
#check G103.Q
#print axioms G103.Q
#check G103.Algebra.hd
#print axioms G103.Algebra.hd
#check G103.Algebra.zhd
#print axioms G103.Algebra.zhd
#check G103.Algebra.ax
#print axioms G103.Algebra.ax
#check G103.Algebra.comb
#print axioms G103.Algebra.comb
#check G103.Algebra.lin
#print axioms G103.Algebra.lin
#check G103.Algebra.qeval
#print axioms G103.Algebra.qeval
#check G103.Algebra.sqform
#print axioms G103.Algebra.sqform
#check G103.Algebra.schur
#print axioms G103.Algebra.schur
#check G103.Algebra.qscale
#print axioms G103.Algebra.qscale
#check G103.Algebra.add
#print axioms G103.Algebra.add
#check G103.Algebra.linMap
#print axioms G103.Algebra.linMap
#check G103.Algebra.act
#print axioms G103.Algebra.act
#check G103.Algebra.pTerm
#print axioms G103.Algebra.pTerm
#check G103.Algebra.gW
#print axioms G103.Algebra.gW
#check G103.Algebra.gap
#print axioms G103.Algebra.gap
#check G103.Algebra.capW
#print axioms G103.Algebra.capW
#check G103.Algebra.gapFin
#print axioms G103.Algebra.gapFin
#check G103.Algebra.gapTest
#print axioms G103.Algebra.gapTest
#check G103.Algebra.Exp
#print axioms G103.Algebra.Exp
#check G103.Algebra.exps
#print axioms G103.Algebra.exps
#check G103.Algebra.key
#print axioms G103.Algebra.key
#check G103.Algebra.Ledger
#print axioms G103.Algebra.Ledger
#check G103.Algebra.enter
#print axioms G103.Algebra.enter
#check G103.Algebra.offdiag
#print axioms G103.Algebra.offdiag
#check G103.Algebra.collect
#print axioms G103.Algebra.collect
#check G103.Algebra.weight
#print axioms G103.Algebra.weight
#check G103.Algebra.products
#print axioms G103.Algebra.products
#check G103.det3
#print axioms G103.det3
#check G103.Label.off
#print axioms G103.Label.off
#check G103.Label.shifts
#print axioms G103.Label.shifts
#check G103.Label.indic
#print axioms G103.Label.indic
#check G103.Algebra.realSteps
#print axioms G103.Algebra.realSteps
#check G103.Algebra.lw
#print axioms G103.Algebra.lw
#check G103.Algebra.ly
#print axioms G103.Algebra.ly
#check G103.Algebra.top
#print axioms G103.Algebra.top
#check G103.Algebra.lit
#print axioms G103.Algebra.lit
#check G103.Algebra.extra
#print axioms G103.Algebra.extra
#check G103.Algebra.litTest
#print axioms G103.Algebra.litTest
#check G103.Poly.ZP
#print axioms G103.Poly.ZP
#check G103.Poly.RP
#print axioms G103.Poly.RP
#check G103.Poly.Bits
#print axioms G103.Poly.Bits
#check G103.Algebra.mix
#print axioms G103.Algebra.mix
#check G103.Algebra.negative
#print axioms G103.Algebra.negative
#check G103.Algebra.testAt
#print axioms G103.Algebra.testAt
#check G103.Algebra.block
#print axioms G103.Algebra.block
#check G103.Algebra.panel
#print axioms G103.Algebra.panel
#check G103.Algebra.tile
#print axioms G103.Algebra.tile
#check G103.Algebra.cross
#print axioms G103.Algebra.cross
#check G103.Algebra.pull
#print axioms G103.Algebra.pull
#check G103.Algebra.lval
#print axioms G103.Algebra.lval
#check G103.Algebra.zz
#print axioms G103.Algebra.zz
#check G103.Algebra.re
#print axioms G103.Algebra.re
#check G103.Algebra.Col
#print axioms G103.Algebra.Col
#check G103.Algebra.Col.c
#print axioms G103.Algebra.Col.c
#check G103.Algebra.Col.h
#print axioms G103.Algebra.Col.h
#check G103.Algebra.Col.A
#print axioms G103.Algebra.Col.A
#check G103.Algebra.Col.P
#print axioms G103.Algebra.Col.P
#check G103.Algebra.Col.y
#print axioms G103.Algebra.Col.y
#check G103.Algebra.Col.w
#print axioms G103.Algebra.Col.w
#check G103.Algebra.Col.η
#print axioms G103.Algebra.Col.η
#check G103.Algebra.Col.ω
#print axioms G103.Algebra.Col.ω
#check G103.Algebra.Col.vec
#print axioms G103.Algebra.Col.vec
#check G103.Algebra.Col.Good
#print axioms G103.Algebra.Col.Good
#check G103.Algebra.project
#print axioms G103.Algebra.project
#check G103.Algebra.Pass
#print axioms G103.Algebra.Pass
#check G103.Poly.Split
#print axioms G103.Poly.Split
#check G103.Algebra.Check
#print axioms G103.Algebra.Check
#check G103.Algebra.ray
#print axioms G103.Algebra.ray
#check G103.Algebra.step
#print axioms G103.Algebra.step
#check G103.Algebra.sweep
#print axioms G103.Algebra.sweep
#check G103.Poly.Split.mass
#print axioms G103.Poly.Split.mass
#check G103.Data.vE2
#print axioms G103.Data.vE2
#check G103.Data.vE3
#print axioms G103.Data.vE3
#check G103.Data.vD4
#print axioms G103.Data.vD4
#check G103.Data.vD6
#print axioms G103.Data.vD6
#check G103.Data.vD9
#print axioms G103.Data.vD9
#check G103.Data.vU4
#print axioms G103.Data.vU4
#check G103.Data.vU5
#print axioms G103.Data.vU5
#check G103.Data.vU6
#print axioms G103.Data.vU6
#check G103.Data.vU7
#print axioms G103.Data.vU7
