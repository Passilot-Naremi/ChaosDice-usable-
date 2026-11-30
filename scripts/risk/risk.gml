function compute_next_turn_risk(_alive, _hp, _prev_hp, _until_pity, _surge, _prohibited, _luck, _finalstand) {
    // 1. Deterministic game rules first (0.0% to 100.0%)
    if (!_alive) return 100.0;
    if (_luck > 0) return 0.0;               // Horseshoe removes all risk
    if (_finalstand) return 0.0;             // Saving Grace revives on lethal hit
    if (_hp <= 1 && _surge > 0) return 100.0; // Guaranteed death from surge

    // 2. Trained parameters from ml/model_weights.json
    var _mean    = [
    4.395604395604396,
    2.5054945054945055,
    0.21978021978021978,
    0.2967032967032967,
    0.07692307692307693
  ];
    var _scale   = [
    2.2816955372739463,
    1.853856250420339,
    0.41409766332784165,
    0.4568046085895938,
    1.6457121724415842
  ];
    var _weights = [
    -3.130865454204862,
    -1.6040819645665498,
    0.8341849920452752,
    0.2859770810501604,
    -0.8029519947789961
  ];
    var _bias    = -0.9426;

    // 3. Clamped 5-feature input: [hp, until_pity, surge_active, prohibited_active, hp_delta]
    var _sample = [
        clamp(_hp, 1, 8),
        clamp(_until_pity, 0, 5),
        (_surge > 0) ? 1 : 0,
        (_prohibited > 0) ? 1 : 0,
        clamp(_hp - _prev_hp, -7, 7)
    ];

    // 4. Standardized logistic regression -> 0.0 to 100.0%
    var _z = _bias;
    for (var i = 0; i < 5; i++) {
        var _s = (_scale[i] == 0) ? 0 : (_sample[i] - _mean[i]) / _scale[i];
        _z += _weights[i] * _s;
    }

    var _prob = 1.0 / (1.0 + exp(-_z));
    return _prob * 100.0;
}
