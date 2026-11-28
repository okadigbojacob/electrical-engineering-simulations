function test_loadflow()
a = radial_loadflow(0); b = radial_loadflow(1); c = radial_loadflow(1.5);
assert(max(abs(a.voltage_pu-1))<1e-12);
assert(a.total_loss_kW<1e-12);
assert(all(b.voltage_pu>0 & b.voltage_pu<=1));
assert(b.total_loss_kW>0);
assert(b.balance_error_kVA<1e-5);
assert(c.balance_error_kVA<1e-5);
assert(min(c.voltage_pu)<min(b.voltage_pu));
assert(c.total_loss_kW>b.total_loss_kW);
try
    radial_loadflow(-1);
catch
    disp('All nine checks passed.'); return
end
error('Negative load multiplier was not rejected.');
end
