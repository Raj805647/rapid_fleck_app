

enum MasterType {
  professional('1'),
  specialization('2'),
  symptom('3'),
  language('4'),
  days('5');

  final String value;

  const MasterType(this.value);
}

enum ApiAction {
  sendOtp('send_otp'),
  verifyOtp('verify_otp'),
  updateProfile('update_profile'),
  addCommitteeMember('add_committee_member'),
  stateMaster('get_states'),
  createSociety('create_society'),
  cityMaster('get_cities'),
  societyTypeMaster('society_type_master'),
  societiesList('get_society_list'),
  getUserProfile('get_user_profile_details'),
  updateProperty('update_property_details'),
  getRolePosition('get_role_positions'),
  payMaintenance('pay_maintenance'),
  committeeMemberList('get_committee_member_list'),
  flatsBySociety('get_society_flat'),
  complaintCategory('complain_master'),
  complaintList('get_complain_list'),
  updateComplaintStatus('update_complain_status'),
  addComplaint('add_complain');

  final String path;

  const ApiAction(this.path);

  @override
  String toString() => path;
}
