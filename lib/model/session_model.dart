//
//
// class SessionModel {
//   final int? responseCode;
//   final String? responseState;
//   final String? responseText;
//   final Data? data;
//
//   SessionModel({
//     this.responseCode,
//     this.responseState,
//     this.responseText,
//     this.data,
//   });
//
//   factory SessionModel.fromJson(Map<String, dynamic> json) => SessionModel(
//     responseCode: json["responseCode"],
//     responseState: json["responseState"],
//     responseText: json["responseText"],
//     data: json["data"] == null ? null : Data.fromJson(json["data"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "responseCode": responseCode,
//     "responseState": responseState,
//     "responseText": responseText,
//     "data": data?.toJson(),
//   };
// }
//
// class Data {
//   final int? pageNo;
//   final int? limit;
//   final String? listing;
//   final int? totalRecords;
//   final int? currentCount;
//   final int? totalNoOfPages;
//   final List<SessionDetail>? sessionDetails;
//   final List<dynamic>? coachDetails;
//   final int? upcomingTotalRecords;
//   final int? upcomingCurrentCount;
//   final int? upcomingTotalNoOfPages;
//   List<UpcomingSessionDetail>? upcomingSessionDetails; // Non-final to allow reassignment
//   final List<UpcomingCoachDetail>? upcomingCoachDetails;
//   final int? pastTotalRecords;
//   final int? pastCurrentCount;
//   final int? pastTotalNoOfPages;
//   final List<dynamic>? pastSessionDetails;
//   final List<dynamic>? pastCoachDetails;
//
//   Data({
//     this.pageNo,
//     this.limit,
//     this.listing,
//     this.totalRecords,
//     this.currentCount,
//     this.totalNoOfPages,
//     this.sessionDetails,
//     this.coachDetails,
//     this.upcomingTotalRecords,
//     this.upcomingCurrentCount,
//     this.upcomingTotalNoOfPages,
//     this.upcomingSessionDetails,
//     this.upcomingCoachDetails,
//     this.pastTotalRecords,
//     this.pastCurrentCount,
//     this.pastTotalNoOfPages,
//     this.pastSessionDetails,
//     this.pastCoachDetails,
//   });
//
//   factory Data.fromJson(Map<String, dynamic> json) => Data(
//     pageNo: json["page_no"],
//     limit: json["limit"],
//     listing: json["listing"],
//     totalRecords: json["total_records"],
//     currentCount: json["current_count"],
//     totalNoOfPages: json["total_no_of_pages"],
//     sessionDetails: json["session_details"] == null
//         ? []
//         : List<SessionDetail>.from(
//         json["session_details"]!.map((x) => SessionDetail.fromJson(x))),
//     coachDetails: json["coach_details"] == null
//         ? []
//         : List<dynamic>.from(json["coach_details"]!.map((x) => x)),
//     upcomingTotalRecords: json["upcoming_total_records"],
//     upcomingCurrentCount: json["upcoming_current_count"],
//     upcomingTotalNoOfPages: json["upcoming_total_no_of_pages"],
//     upcomingSessionDetails: json["upcoming_session_details"] == null
//         ? []
//         : List<UpcomingSessionDetail>.from(json["upcoming_session_details"]!
//         .map((x) => UpcomingSessionDetail.fromJson(x))),
//     upcomingCoachDetails: json["upcoming_coach_details"] == null
//         ? []
//         : List<UpcomingCoachDetail>.from(
//         json["upcoming_coach_details"]!.map((x) => UpcomingCoachDetail.fromJson(x))),
//     pastTotalRecords: json["past_total_records"],
//     pastCurrentCount: json["past_current_count"],
//     pastTotalNoOfPages: json["past_total_no_of_pages"],
//     pastSessionDetails: json["past_session_details"] == null
//         ? []
//         : List<dynamic>.from(json["past_session_details"]!.map((x) => x)),
//     pastCoachDetails: json["past_coach_details"] == null
//         ? []
//         : List<dynamic>.from(json["past_coach_details"]!.map((x) => x)),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "page_no": pageNo,
//     "limit": limit,
//     "listing": listing,
//     "total_records": totalRecords,
//     "current_count": currentCount,
//     "total_no_of_pages": totalNoOfPages,
//     "session_details": sessionDetails == null
//         ? []
//         : List<dynamic>.from(sessionDetails!.map((x) => x.toJson())),
//     "coach_details":
//     coachDetails == null ? [] : List<dynamic>.from(coachDetails!.map((x) => x)),
//     "upcoming_total_records": upcomingTotalRecords,
//     "upcoming_current_count": upcomingCurrentCount,
//     "upcoming_total_no_of_pages": upcomingTotalNoOfPages,
//     "upcoming_session_details": upcomingSessionDetails == null
//         ? []
//         : List<dynamic>.from(upcomingSessionDetails!.map((x) => x.toJson())),
//     "upcoming_coach_details": upcomingCoachDetails == null
//         ? []
//         : List<dynamic>.from(upcomingCoachDetails!.map((x) => x.toJson())),
//     "past_total_records": pastTotalRecords,
//     "past_current_count": pastCurrentCount,
//     "past_total_no_of_pages": pastTotalNoOfPages,
//     "past_session_details":
//     pastSessionDetails == null ? [] : List<dynamic>.from(pastSessionDetails!.map((x) => x)),
//     "past_coach_details":
//     pastCoachDetails == null ? [] : List<dynamic>.from(pastCoachDetails!.map((x) => x)),
//   };
// }
//
// class SessionDetail {
//   final int? sessionId;
//   final String? startTime;
//   final String? date;
//   final double? price;
//   final String? sessionType; // ✅ Newly added field
//
//   SessionDetail({
//     this.sessionId,
//     this.startTime,
//     this.date,
//     this.price,
//     this.sessionType,
//   });
//
//   factory SessionDetail.fromJson(Map<String, dynamic> json) => SessionDetail(
//     sessionId: json["session_id"],
//     startTime: json["start_time"],
//     date: json["date"],
//     price: json["price"]?.toDouble(),
//     sessionType: json["session_type"], // ✅ Parsing from JSON
//   );
//
//   Map<String, dynamic> toJson() => {
//     "session_id": sessionId,
//     "start_time": startTime,
//     "date": date,
//     "price": price,
//     "session_type": sessionType, // ✅ Serializing to JSON
//   };
// }
//
// class UpcomingCoachDetail {
//   final String? fName;
//   final String? lName;
//   final dynamic contactNumber;
//   final String? aboutMe;
//   final int? zipCode;
//   final String? image;
//   final String? meetingLink;
//
//   UpcomingCoachDetail({
//     this.fName,
//     this.lName,
//     this.contactNumber,
//     this.aboutMe,
//     this.zipCode,
//     this.image,
//     this.meetingLink,
//   });
//
//   factory UpcomingCoachDetail.fromJson(Map<String, dynamic> json) => UpcomingCoachDetail(
//     fName: json["f_name"],
//     lName: json["l_name"],
//     contactNumber: json["contact_number"],
//     aboutMe: json["about_me"],
//     zipCode: json["zip_code"],
//     image: json["image"],
//     meetingLink: json["meetinglink"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "f_name": fName,
//     "l_name": lName,
//     "contact_number": contactNumber,
//     "about_me": aboutMe,
//     "zip_code": zipCode,
//     "image": image,
//     "meetinglink": meetingLink,
//   };
// }
//
// class UpcomingSessionDetail {
//   final String? date;
//   final String? startTime;
//   final String? sessionType;
//   final String? status;
//   final int? sessionStatusId;
//   final int? bookingStatusId;
//   final int? isDeletable;
//   final int? isCancelable;
//   final String? coach;
//   final int? bookingId;
//   final int? sessionId;
//   final int? sessionPrice;
//   final String? action;
//   final int? cancel;
//
//   UpcomingSessionDetail({
//     this.date,
//     this.startTime,
//     this.sessionType,
//     this.status,
//     this.sessionStatusId,
//     this.bookingStatusId,
//     this.isDeletable,
//     this.isCancelable,
//     this.coach,
//     this.bookingId,
//     this.sessionId,
//     this.sessionPrice,
//     this.action,
//     this.cancel,
//   });
//
//   factory UpcomingSessionDetail.fromJson(Map<String, dynamic> json) => UpcomingSessionDetail(
//     date: json["date"],
//     startTime: json["start_time"],
//     sessionType: json["session_type"],
//     status: json["status"],
//     sessionStatusId: json["session_status_id"],
//     bookingStatusId: json["booking_status_id"],
//     isDeletable: json["is_deletable"],
//     isCancelable: json["is_cancelable"],
//     coach: json["coach"],
//     bookingId: json["booking_id"],
//     sessionId: json["session_id"],
//     sessionPrice: json["session_price"],
//     action: json["action"],
//     cancel: json["cancel"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "date": date,
//     "start_time": startTime,
//     "session_type": sessionType,
//     "status": status,
//     "session_status_id": sessionStatusId,
//     "booking_status_id": bookingStatusId,
//     "is_deletable": isDeletable,
//     "is_cancelable": isCancelable,
//     "coach": coach,
//     "booking_id": bookingId,
//     "session_id": sessionId,
//     "session_price": sessionPrice,
//     "action": action,
//     "cancel": cancel,
//   };
// }
//




class SessionModel {
  final int? responseCode;
  final String? responseState;
  final String? responseText;
  final Data? data;

  SessionModel({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory SessionModel.fromJson(Map<String, dynamic> json) => SessionModel(
    responseCode: json["responseCode"],
    responseState: json["responseState"],
    responseText: json["responseText"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "responseState": responseState,
    "responseText": responseText,
    "data": data?.toJson(),
  };
}

class Data {
  final int? pageNo;
  final int? limit;
  final String? listing;
  final int? totalRecords;
  final int? currentCount;
  final int? totalNoOfPages;
  final List<SessionDetail>? sessionDetails;
  final List<dynamic>? coachDetails;
  final int? upcomingTotalRecords;
  final int? upcomingCurrentCount;
  final int? upcomingTotalNoOfPages;
  List<UpcomingSessionDetail>? upcomingSessionDetails;
  final List<UpcomingCoachDetail>? upcomingCoachDetails;
  final int? pastTotalRecords;
  final int? pastCurrentCount;
  final int? pastTotalNoOfPages;
  final List<dynamic>? pastSessionDetails;
  final List<dynamic>? pastCoachDetails;

  Data({
    this.pageNo,
    this.limit,
    this.listing,
    this.totalRecords,
    this.currentCount,
    this.totalNoOfPages,
    this.sessionDetails,
    this.coachDetails,
    this.upcomingTotalRecords,
    this.upcomingCurrentCount,
    this.upcomingTotalNoOfPages,
    this.upcomingSessionDetails,
    this.upcomingCoachDetails,
    this.pastTotalRecords,
    this.pastCurrentCount,
    this.pastTotalNoOfPages,
    this.pastSessionDetails,
    this.pastCoachDetails,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    pageNo: json["page_no"],
    limit: json["limit"],
    listing: json["listing"],
    totalRecords: json["total_records"],
    currentCount: json["current_count"],
    totalNoOfPages: json["total_no_of_pages"],
    sessionDetails: json["session_details"] == null
        ? []
        : List<SessionDetail>.from(
        json["session_details"]!.map((x) => SessionDetail.fromJson(x))),
    coachDetails: json["coach_details"] == null
        ? []
        : List<dynamic>.from(json["coach_details"]!.map((x) => x)),
    upcomingTotalRecords: json["upcoming_total_records"],
    upcomingCurrentCount: json["upcoming_current_count"],
    upcomingTotalNoOfPages: json["upcoming_total_no_of_pages"],
    upcomingSessionDetails: json["upcoming_session_details"] == null
        ? []
        : List<UpcomingSessionDetail>.from(json["upcoming_session_details"]!
        .map((x) => UpcomingSessionDetail.fromJson(x))),
    upcomingCoachDetails: json["upcoming_coach_details"] == null
        ? []
        : List<UpcomingCoachDetail>.from(
        json["upcoming_coach_details"]!.map((x) => UpcomingCoachDetail.fromJson(x))),
    pastTotalRecords: json["past_total_records"],
    pastCurrentCount: json["past_current_count"],
    pastTotalNoOfPages: json["past_total_no_of_pages"],
    pastSessionDetails: json["past_session_details"] == null
        ? []
        : List<dynamic>.from(json["past_session_details"]!.map((x) => x)),
    pastCoachDetails: json["past_coach_details"] == null
        ? []
        : List<dynamic>.from(json["past_coach_details"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "page_no": pageNo,
    "limit": limit,
    "listing": listing,
    "total_records": totalRecords,
    "current_count": currentCount,
    "total_no_of_pages": totalNoOfPages,
    "session_details": sessionDetails == null
        ? []
        : List<dynamic>.from(sessionDetails!.map((x) => x.toJson())),
    "coach_details":
    coachDetails == null ? [] : List<dynamic>.from(coachDetails!.map((x) => x)),
    "upcoming_total_records": upcomingTotalRecords,
    "upcoming_current_count": upcomingCurrentCount,
    "upcoming_total_no_of_pages": upcomingTotalNoOfPages,
    "upcoming_session_details": upcomingSessionDetails == null
        ? []
        : List<dynamic>.from(upcomingSessionDetails!.map((x) => x.toJson())),
    "upcoming_coach_details": upcomingCoachDetails == null
        ? []
        : List<dynamic>.from(upcomingCoachDetails!.map((x) => x.toJson())),
    "past_total_records": pastTotalRecords,
    "past_current_count": pastCurrentCount,
    "past_total_no_of_pages": pastTotalNoOfPages,
    "past_session_details":
    pastSessionDetails == null ? [] : List<dynamic>.from(pastSessionDetails!.map((x) => x)),
    "past_coach_details":
    pastCoachDetails == null ? [] : List<dynamic>.from(pastCoachDetails!.map((x) => x)),
  };
}

class SessionDetail {
  final int? sessionId;
  final String? startTime;
  final String? date;
  final double? price;
  final String? sessionType;
  final dynamic sessionTitle; // ✅ Added field
  final String? sessionDescription; // ✅ Added field

  SessionDetail({
    this.sessionId,
    this.startTime,
    this.date,
    this.price,
    this.sessionType,
    this.sessionTitle,
    this.sessionDescription,
  });

  factory SessionDetail.fromJson(Map<String, dynamic> json) => SessionDetail(
    sessionId: json["session_id"],
    startTime: json["start_time"],
    date: json["date"],
    price: json["price"]?.toDouble(),
    sessionType: json["session_type"],
    sessionTitle: json["session_title"], // ✅ Parsing from JSON
    sessionDescription: json["session_description"], // ✅ Parsing from JSON
  );

  Map<String, dynamic> toJson() => {
    "session_id": sessionId,
    "start_time": startTime,
    "date": date,
    "price": price,
    "session_type": sessionType,
    "session_title": sessionTitle, // ✅ Serializing to JSON
    "session_description": sessionDescription, // ✅ Serializing to JSON
  };
}

class UpcomingCoachDetail {
  final String? fName;
  final String? lName;
  final dynamic contactNumber;
  final String? aboutMe;
  final int? zipCode;
  final String? image;
  final String? meetingLink;

  UpcomingCoachDetail({
    this.fName,
    this.lName,
    this.contactNumber,
    this.aboutMe,
    this.zipCode,
    this.image,
    this.meetingLink,
  });

  factory UpcomingCoachDetail.fromJson(Map<String, dynamic> json) => UpcomingCoachDetail(
    fName: json["f_name"],
    lName: json["l_name"],
    contactNumber: json["contact_number"],
    aboutMe: json["about_me"],
    zipCode: json["zip_code"],
    image: json["image"],
    meetingLink: json["meetinglink"],
  );

  Map<String, dynamic> toJson() => {
    "f_name": fName,
    "l_name": lName,
    "contact_number": contactNumber,
    "about_me": aboutMe,
    "zip_code": zipCode,
    "image": image,
    "meetinglink": meetingLink,
  };
}

class UpcomingSessionDetail {
  final String? date;
  final String? startTime;
  final String? sessionType;
  final String? status;
  final int? sessionStatusId;
  final int? bookingStatusId;
  final int? isDeletable;
  final int? isCancelable;
  final String? coach;
  final int? bookingId;
  final int? sessionId;
  final int? sessionPrice;
  final String? action;
  final int? cancel;
  final dynamic sessionTitle; // ✅ Added field
  final String? sessionDescription; // ✅ Added field

  UpcomingSessionDetail({
    this.date,
    this.startTime,
    this.sessionType,
    this.status,
    this.sessionStatusId,
    this.bookingStatusId,
    this.isDeletable,
    this.isCancelable,
    this.coach,
    this.bookingId,
    this.sessionId,
    this.sessionPrice,
    this.action,
    this.cancel,
    this.sessionTitle,
    this.sessionDescription,
  });

  factory UpcomingSessionDetail.fromJson(Map<String, dynamic> json) => UpcomingSessionDetail(
    date: json["date"],
    startTime: json["start_time"],
    sessionType: json["session_type"],
    status: json["status"],
    sessionStatusId: json["session_status_id"],
    bookingStatusId: json["booking_status_id"],
    isDeletable: json["is_deletable"],
    isCancelable: json["is_cancelable"],
    coach: json["coach"],
    bookingId: json["booking_id"],
    sessionId: json["session_id"],
    sessionPrice: json["session_price"],
    action: json["action"],
    cancel: json["cancel"],
    sessionTitle: json["session_title"], // ✅ Parsing from JSON
    sessionDescription: json["session_description"], // ✅ Parsing from JSON
  );

  Map<String, dynamic> toJson() => {
    "date": date,
    "start_time": startTime,
    "session_type": sessionType,
    "status": status,
    "session_status_id": sessionStatusId,
    "booking_status_id": bookingStatusId,
    "is_deletable": isDeletable,
    "is_cancelable": isCancelable,
    "coach": coach,
    "booking_id": bookingId,
    "session_id": sessionId,
    "session_price": sessionPrice,
    "action": action,
    "cancel": cancel,
    "session_title": sessionTitle, // ✅ Serializing to JSON
    "session_description": sessionDescription, // ✅ Serializing to JSON
  };
}