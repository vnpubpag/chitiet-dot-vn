<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_01_DKTD_HDDT_TT91">
		<xsl:param name="MSo"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
					<div class="bieu_mau_div" style="width: 30%; float: right;">
						<div><b>Mẫu số: 
								<xsl:value-of select="$MSo"/>
							</b>
							<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
						</div>
					</div>
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
					</td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top"/>
				</tr>
				<tr>
					<td class="tentkhai">
						TỜ KHAI
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttchunghddt/Ten,$smallcase,$uppercase)"/>
					</td>
				</tr>
			<br/>
				<tr>
					<td class="align-c">
						<xsl:if test="TKhai/DLTKhai/TTChung/HThuc ='1'">
							[X] Đăng ký mới <br/>
							[ ] Thay đổi thông tin
                        </xsl:if>
						<xsl:if test="TKhai/DLTKhai/TTChung/HThuc ='2'">
							[ ] Đăng ký mới <br/>
							[X] Thay đổi thông tin
                        </xsl:if>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_DKTD_HDDT">
	<xsl:variable name="kskthue" select="TKhai/DLTKhai/TTChung"/>
	<br/><span>Chúng tôi cam kết hoàn toàn chịu trách nhiệm trước pháp luật về tính chính xác, trung thực của nội dung nêu trên và thực hiện theo đúng quy định của pháp luật.</span><br/>
	<br/>
	<br/>
	<div><b><i>Ghi chú:</i></b></div>
	<div>(*) Đối với người đại diện là người Việt Nam điền thông tin số CC/CCCD/số định danh. Việc sử dụng CC/CCCD/số định danh theo quy định pháp luật về căn cước</div>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i><xsl:value-of select="$kskthue/DDanh"/>,	Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/NLap,'dd')"/> 
				tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/NLap,'mm')"/> 
				năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/NLap,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td width="25%">
					<br/> <br/>
				</td>
				<td colspan="1" width="30%">
					<!-- <xsl:value-of select="$kskthue/TDLThue"/> -->
					 <br/>
				</td>
				<td width="50%" class="align-c">
				<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI ĐIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				<br/>
				<i>Chữ ký số, chữ ký điện tử của người nộp thuế</i>
				</td>
			</tr>
			<tr>
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="ndtkhaihddt" select="TKhai/DLTKhai/NDTKhai"/>
	<xsl:variable name="moTaBieuMau" select="''"/>
	<xsl:variable name="ghiChuPL" select="''"/>
	  <xsl:call-template name="tkhaiHeader_01_DKTD_HDDT_TT91">
		<xsl:with-param name="MSo" select="'01/ĐKTĐ-HĐĐT'"/>
		<xsl:with-param name="moTaBieuMau" select="'Kèm theo Thông tư số 91/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
					<table class="tkhai_table">
						<tr>
								<td colspan="5" class="align-l">
									Tên người nộp thuế:
								</td>
								<td colspan="5" class="align-l">
									<xsl:value-of select="TKhai/DLTKhai/TTChung/TNNT"/>
								</td>
						</tr>
						<tr>
								<td colspan="5" class="align-l">
									Mã số thuế:
								</td>
								<td colspan="5" class="align-l">
									<xsl:value-of select="TKhai/DLTKhai/TTChung/MST"/>
								</td>
						</tr>
						<tr>
								<td colspan="5" class="align-l">
									Cơ quan thuế quản lý:
								</td>
								<td colspan="5" class="align-l">
									<xsl:value-of select="TKhai/DLTKhai/TTChung/CQTQLy"/>
								</td>
						</tr>
						<tr>
								<td colspan="3" class="align-l">
									Người liên hệ: (Đại diện theo pháp luật/ Hộ kinh doanh, cá nhân kinh doanh)
								</td>
								<td colspan="2" class="align-l">
									<xsl:value-of select="TKhai/DLTKhai/TTChung/TNDDPLuat"/>
								</td>
								<td colspan="3" class="align-l">Điện thoại liên hệ: (Đại diện theo pháp luật/ Hộ kinh doanh, cá nhân kinh doanh)
								</td>
								<td colspan="2" class="align-l">
									<xsl:value-of select="TKhai/DLTKhai/TTChung/DTDDPLuat"/>
								</td>
						</tr>
						<tr>
								<td colspan="3" class="align-l">
									Số định danh cá nhân (*):
								</td>
								<td colspan="2" class="align-l">
									<xsl:value-of select="TKhai/DLTKhai/TTChung/CCCDan"/>
								</td>
								<td colspan="3" class="align-l">
									Số hộ chiếu:
								</td>
								<td colspan="2" class="align-l">
									<xsl:value-of select="TKhai/DLTKhai/TTChung/SHChieu"/>
								</td>
						</tr>
						<tr>
								<td colspan="3" class="align-l">
									Ngày tháng năm sinh:
								</td>
								<td colspan="2" class="align-l">
									<xsl:value-of select="ihtkk:stringDatetime(TKhai/DLTKhai/TTChung/NSDDPLuat,'dd/mm/yyyy')"/>
								</td>
								<td colspan="5" class="align-l"/>
						</tr>
						<tr>
								<td colspan="3" class="align-l">
									Địa chỉ liên hệ của người nộp thuế: 
								</td>
								<td colspan="2" class="align-l">
									<xsl:value-of select="TKhai/DLTKhai/TTChung/DCLHe"/>
								</td>
								<td colspan="3" class="align-l">
									Thư điện tử của người nộp thuế: 
								</td>
								<td colspan="2" class="align-l">
									<xsl:value-of select="TKhai/DLTKhai/TTChung/DCTDTu"/>
								</td>
						</tr>	
						<tr>
								<td colspan="10" class="align-l">
								Theo Nghị định số 254/2026/NĐ-CP của Chính phủ, chúng tôi/tôi thuộc đối tượng sử dụng hóa đơn điện tử. Chúng tôi/tôi đăng ký/thay đổi thông tin đã đăng ký với cơ quan thuế về việc sử dụng hóa đơn điện tử như sau:</td>
						</tr>	
						<tr>
								<td colspan="10" class="align-l">
								<b>1. Hình thức hóa đơn</b>
								</td>
						</tr>
						<tr>
								<td colspan="10" class="align-l">
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTHDon/CMa ='1'">[X] Có mã của cơ quan thuế</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTHDon/CMa ='0'">[ ] Có mã của cơ quan thuế</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTHDon/CMTMTTien ='1'">[X] Hóa đơn điện tử khởi tạo từ máy tính tiền có mã của cơ quan thuế</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTHDon/CMTMTTien ='0'">[ ] Hóa đơn điện tử khởi tạo từ máy tính tiền có mã của cơ quan thuế</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTHDon/KCMTMTTien ='1'">[X] Hóa đơn điện tử khởi tạo từ máy tính tiền không có mã của cơ quan thuế</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTHDon/KCMTMTTien ='0'">[ ] Hóa đơn điện tử khởi tạo từ máy tính tiền không có mã của cơ quan thuế</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTHDon/KCMa ='1'">[X] Hóa đơn điện tử không có mã của cơ quan thuế</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTHDon/KCMa ='0'">[ ] Hóa đơn điện tử không có mã của cơ quan thuế</xsl:if><br/>
								</td>
						</tr>
						<tr>
								<td colspan="10" class="align-l">
								<b>2. Hình thức gửi dữ liệu hóa đơn điện tử</b>
								</td>
						</tr>
						<tr>
							<td colspan="10" class="align-l">
								a. Trường hợp sử dụng hóa đơn điện tử có mã trên Hệ thống thông tin quản lý thuế hoặc tổ chức cung cấp dịch vụ hóa đơn điện tử được Cục Thuế ủy thác
								</td>
						</tr>
						<tr>
								<td colspan="10" class="align-l">
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTGDLHDDT/NNTDBKKhan ='1'">
										[X]  Doanh nghiệp nhỏ và vừa, hợp tác xã, liên hiệp hợp tác xã, hộ kinh doanh, cá nhân kinh doanh tại địa bàn có điều kiện kinh tế xã hội khó khăn, địa bàn có điều kiện kinh tế xã hội đặc biệt khó khăn (khoản 1 Điều 11 của Nghị định số 254/2026/NĐ-CP của Chính phủ).
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTGDLHDDT/NNTDBKKhan ='0'">
										[ ] Doanh nghiệp nhỏ và vừa, hợp tác xã, liên hiệp hợp tác xã, hộ kinh doanh, cá nhân kinh doanh tại địa bàn có điều kiện kinh tế xã hội khó khăn, địa bàn có điều kiện kinh tế xã hội đặc biệt khó khăn (khoản 1 Điều 11 của Nghị định số 254/2026/NĐ-CP của Chính phủ).
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTGDLHDDT/CQXLTSCong ='1'">
										[X] Cơ quan thuế hoặc cơ quan được giao nhiệm vụ tổ chức, xử lý tài sản công theo quy định pháp luật về quản lý, sử dụng tài sản công (khoản 2 Điều 11 của Nghị định số 254/2026/NĐ-CP của Chính phủ).
										</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTGDLHDDT/CQXLTSCong ='0'">
										[ ]   Cơ quan thuế hoặc cơ quan được giao nhiệm vụ tổ chức, xử lý tài sản công theo quy định pháp luật về quản lý, sử dụng tài sản công (khoản 2 Điều 11 của Nghị định số 254/2026/NĐ-CP của Chính phủ).
										</xsl:if><br/>
								</td>
						</tr>
						<tr>
							<td colspan="10" class="align-l">
								b. Trường hợp sử dụng hóa đơn điện tử không có mã của cơ quan thuế:
								</td>
						</tr>
						<tr>
								<td colspan="10" class="align-l">
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTGDLHDDT/CDLTTDCQT ='1'">
										[X] Gửi trực tiếp đến cơ quan thuế (điểm b1 khoản 3 Điều 16 của Nghị định số 254/2026/NĐ-CP của Chính phủ).
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTGDLHDDT/CDLTTDCQT ='0'">
										[ ] Gửi trực tiếp đến cơ quan thuế (điểm b1 khoản 3 Điều 16 của Nghị định số 254/2026/NĐ-CP của Chính phủ).
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTGDLHDDT/CDLQTCTN ='1'">
										[X] Gửi đến cơ quan thuế thông qua tổ chức cung cấp dịch vụ hóa đơn điện tử (điểm b2 khoản 3 Điều 16 của Nghị định số 254/2026/NĐ-CP của Chính phủ).
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTGDLHDDT/CDLQTCTN ='0'">
										[ ] Gửi đến cơ quan thuế thông qua tổ chức cung cấp dịch vụ hóa đơn điện tử (điểm b2 khoản 3 Điều 16 của Nghị định số 254/2026/NĐ-CP của Chính phủ).
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTGDLHDDT/TCNNgoai ='1'">
										[X] Tổ chức nước ngoài có hoạt động kinh doanh, cung cấp dịch vụ thông qua nền tảng thương mại điện tử, nền tảng số khác (điểm a.1.3 khoản 3 Điều 16 của Nghị định số 254/2026/NĐ-CP của Chính phủ). 
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/HTGDLHDDT/TCNNgoai ='0'">
										[ ] Tổ chức nước ngoài có hoạt động kinh doanh, cung cấp dịch vụ thông qua nền tảng thương mại điện tử, nền tảng số khác (điểm a.1.3 khoản 3 Điều 16 của Nghị định số 254/2026/NĐ-CP của Chính phủ). 
									</xsl:if><br/>
								</td>
						</tr>
						<tr>
								<td colspan="10" class="align-l">
								<b>3. Phương thức chuyển dữ liệu hóa đơn điện tử</b>
								</td>
						</tr>
						<tr>
								<td colspan="10" class="align-l">
									<xsl:if test="TKhai/DLTKhai/NDTKhai/PThuc/CDDu ='1'">
										[X] Chuyển đầy đủ nội dung từng hóa đơn.
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/PThuc/CDDu ='0'">
										[ ] Chuyển đầy đủ nội dung từng hóa đơn.
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/PThuc/CDLTHDThu ='1'">
										[X] Chuyển dữ liệu bảng tổng hợp doanh thu theo Bảng tổng hợp doanh thu theo Mẫu số 01/TH-DT (điểm a khoản 6 Điều 4 của Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính).
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/PThuc/CDLTHDThu ='0'">
										[ ] Chuyển dữ liệu bảng tổng hợp doanh thu theo Bảng tổng hợp doanh thu theo Mẫu số 01/TH-DT (điểm a khoản 6 Điều 4 của Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính).
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/PThuc/CBTHop ='1'">
										[X] Chuyển dữ liệu hóa đơn điện tử theo Bảng tổng hợp dữ liệu hóa đơn điện tử theo Mẫu số 01/TH-HĐĐT (điểm b khoản 6 Điều 4 của Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính).
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/PThuc/CBTHop ='0'">
										[ ] Chuyển dữ liệu hóa đơn điện tử theo Bảng tổng hợp dữ liệu hóa đơn điện tử theo Mẫu số 01/TH-HĐĐT (điểm b khoản 6 Điều 4 của Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính).
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/PThuc/CTTCTGDich ='1'">
										[X] Chuyển cơ sở dữ liệu thông tin chi tiết giao dịch phát sinh theo Bảng thông tin chi tiết giao dịch theo Mẫu số 01/TTGD (điểm c khoản 6 Điều 4 của Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính).
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/PThuc/CTTCTGDich ='0'">
										[ ] Chuyển cơ sở dữ liệu thông tin chi tiết giao dịch phát sinh theo Bảng thông tin chi tiết giao dịch theo Mẫu số 01/TTGD (điểm c khoản 6 Điều 4 của Thông tư số 91/2026/TT-BTC của Bộ trưởng Bộ Tài chính).
									</xsl:if>
									<br/>
								</td>
						</tr>
						<tr>
								<td colspan="10" class="align-l">
								<b>4. Loại hóa đơn sử dụng</b>
								</td>
						</tr>
						<tr>
								<td colspan="10" class="align-l">
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDGTGT ='1'">
									[X] Hóa đơn GTGT
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDGTGT ='0'">
										[ ] Hóa đơn GTGT
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDGTGTTHBLai ='1'">
										[X] Hóa đơn GTGT tích hợp biên lai thu thuế, phí, lệ phí
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDGTGTTHBLai ='0'">
										[ ] Hóa đơn GTGT tích hợp biên lai thu thuế, phí, lệ phí
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDBHang ='1'">
									[X] Hóa đơn bán hàng
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDBHang ='0'">
										[ ] Hóa đơn bán hàng
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDBHTHBLai ='1'">
										[X] Hóa đơn bán hàng tích hợp biên lai thu thuế, phí, lệ phí
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDBHTHBLai ='0'">
										[ ] Hóa đơn bán hàng tích hợp biên lai thu thuế, phí, lệ phí
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDTMai ='1'">
										[X] Hóa đơn thương mại
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDTMai ='0'">
										[ ] Hóa đơn thương mại
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDNCCNNgoai ='1'">
										[X] Hóa đơn nhà cung cấp ở nước ngoài không có cơ sở thường trú tại Việt Nam
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDNCCNNgoai ='0'">
										[ ] Hóa đơn nhà cung cấp ở nước ngoài không có cơ sở thường trú tại Việt Nam
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDBTSCong ='1'">
										[X] Hóa đơn bán tài sản công
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDBTSCong ='0'">
										[ ] Hóa đơn bán tài sản công
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDBHDTQGia ='1'">
										[X] Hóa đơn bán hàng dự trữ quốc gia
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDBHDTQGia ='0'">
										[ ] Hóa đơn bán hàng dự trữ quốc gia
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDKhac ='1'">
										[X] Các loại hóa đơn khác
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/HDKhac ='0'">
										[ ] Các loại hóa đơn khác
									</xsl:if><br/>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/CTu ='1'">
										[X] Các chứng từ được in, phát hành, sử dụng và quản lý như hóa đơn.
									</xsl:if>
									<xsl:if test="TKhai/DLTKhai/NDTKhai/LHDSDung/CTu ='0'">
										[ ] Các chứng từ được in, phát hành, sử dụng và quản lý như hóa đơn.
									</xsl:if><br/>
								</td>
						</tr>
						<tr>
								<td colspan="10" class="align-l">
								<b>5. Danh sách chứng thư số sử dụng</b>
								</td>
						</tr>
						<tr>
							<td rowspan="2" class="align-c"><b>STT</b></td>
							<td rowspan="2" colspan="3" class="align-c"><b>Tên tổ chức cơ quan chứng thực/cấp/công nhận chữ ký số, chữ ký điện tử</b></td>
							<td rowspan="2" colspan="3" class="align-c"><b>Số sê-ri chứng thư</b></td>
							<td colspan="2" class="align-c"><b>Thời hạn sử dụng chứng thư số</b></td>
							<td rowspan="2" class="align-c"><b>Hình thức đăng ký (Thêm mới, gia hạn, ngừng sử dụng)</b></td>					   						   						   						   						   
						 </tr>
						<tr>
								<td class="align-c"><b>Từ ngày</b></td>
								<td class="align-c"><b>Đến ngày</b></td>
						</tr>
							<xsl:for-each select="TKhai/DLTKhai/NDTKhai/DSCTSSDung/CTS">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td colspan="3" class="align-l"><xsl:value-of select="TTChuc"/></td>
								  <td colspan="3" class="align-l"><xsl:value-of select="Seri"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(DNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c">
									<xsl:if test="HThuc ='1'">Thêm mới
									</xsl:if>
									<xsl:if test="HThuc ='2'">Gia hạn
									</xsl:if>
									<xsl:if test="HThuc ='3'">Ngừng sử dụng
									</xsl:if>
								  </td>
								</tr>
							</xsl:for-each>	
						<tr>
								<td colspan="10" class="align-l">
								<b>6. Đăng ký ủy nhiệm lập hóa đơn</b>
								</td>
						</tr>
						<tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Tên loại hóa đơn ủy nhiệm</b></td>
							<td class="align-c"><b>Ký hiệu mẫu hóa đơn</b></td>
							<td class="align-c"><b>Ký hiệu hóa đơn ủy nhiệm</b></td>
							<td class="align-c"><b>Bên ủy nhiệm/ Bên nhận ủy nhiệm</b></td>
							<td class="align-c"><b>Mã số thuế/số định danh cá nhân</b></td>
							<td class="align-c"><b>Mục đích ủy nhiệm</b></td>
							<td class="align-c"><b>Thời hạn ủy nhiệm</b></td>
							<td colspan="2" class="align-c"><b>Phương thức thanh toán hóa đơn ủy nhiệm</b></td>				   						   						   						   						   
						</tr>
						<tr>
						   <td class="align-c">(1)</td>
						   <td class="align-c">(2)</td>
						   <td class="align-c">(3)</td>
						   <td class="align-c">(4)</td>
						   <td class="align-c">(5)</td>
						   <td class="align-c">(6)</td>
						   <td class="align-c">(7)</td>
						   <td class="align-c">(8)</td>	
						   <td colspan="2" class="align-c">(9)</td>	
						   
						</tr>
						<tr>
						   <td class="align-c"><br/></td>
						   <td class="align-c"><br/></td>
						   <td class="align-c"><br/></td>
						   <td class="align-c"><br/></td>
						   <td class="align-c"><br/></td>
						   <td class="align-c"><br/></td>
						   <td class="align-c"><br/></td>
						   <td class="align-c"><br/></td>
							<td colspan="2" class="align-c"><br/></td>						   
						</tr>
						<tr>
								<td colspan="10" class="align-l">
								<b>7. Tổ chức cung cấp dịch vụ</b>
								</td>
						</tr>
						<tr>
							<td rowspan="2" class="align-c"><b>STT</b></td>
							<td rowspan="2" colspan="4" class="align-c"><b>Tên tổ chức cung cấp dịch vụ</b></td>
							<td rowspan="2" colspan="2" class="align-c"><b>Mã số thuế</b></td>
							<td colspan="2" class="align-c"><b>Thời gian</b></td>
							<td rowspan="2" class="align-c"><b>Ghi chú</b></td>					   						   						   						   						   
						</tr>
						<tr>
								<td class="align-c"><b>Từ ngày</b></td>
								<td class="align-c"><b>Đến ngày</b></td>
						</tr>
							<xsl:for-each select="TKhai/DLTKhai/NDTKhai/TTTCGP/TCGP">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td colspan="4" class="align-l"><xsl:value-of select="TTCGP"/></td>
								  <td colspan="2" class="align-l"><xsl:value-of select="MSTTCGP"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(DNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-l"><xsl:value-of select="GChu"/></td>
								</tr>
							</xsl:for-each>
						<tr>
								<td colspan="10" class="align-l">
								<b>8. Thông tin đơn vị truyền nhận</b>
								</td>
						</tr>
						<tr>
							<td rowspan="2" class="align-c"><b>STT</b></td>
							<td rowspan="2" colspan="4" class="align-c"><b>Tên đơn vị truyền nhận</b></td>
							<td rowspan="2" colspan="2" class="align-c"><b>Mã số thuế</b></td>
							<td colspan="2" class="align-c"><b>Thời gian</b></td>
							<td rowspan="2" class="align-c"><b>Ghi chú</b></td>					   						   						   						   						   
						</tr>
						<tr>
								<td class="align-c"><b>Từ ngày</b></td>
								<td class="align-c"><b>Đến ngày</b></td>
						</tr>
							<xsl:for-each select="TKhai/DLTKhai/NDTKhai/TTTCTN/TCTN">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td colspan="4" class="align-l"><xsl:value-of select="TTCTN"/></td>
								  <td colspan="2" class="align-l"><xsl:value-of select="MSTTCTN"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(DNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-l"><xsl:value-of select="GChu"/></td>
								</tr>
							</xsl:for-each>
							
						<tr>
								<td colspan="10" class="align-l">
								<b>9. Thông tin đơn vị hạch toán phụ thuộc cần cấp quyền tra cứu hóa đơn</b>
								</td>
						</tr>
						<tr>
							<td rowspan="2" class="align-c"><b>STT</b></td>
							<td rowspan="2" colspan="4" class="align-c"><b>Tên đơn vị</b></td>
							<td rowspan="2" colspan="2" class="align-c"><b>Mã số thuế</b></td>
							<td colspan="2" class="align-c"><b>Thời gian</b></td>
							<td rowspan="2" class="align-c"><b>Ghi chú</b></td>					   						   						   						   						   
						</tr>
						<tr>
								<td class="align-c"><b>Từ ngày</b></td>
								<td class="align-c"><b>Đến ngày</b></td>
						</tr>
							<xsl:for-each select="TKhai/DLTKhai/NDTKhai/TTDVHTPT/DVHTPT">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td colspan="4" class="align-l"><xsl:value-of select="TDVHTPT"/></td>
								  <td colspan="2" class="align-l"><xsl:value-of select="MSTDVHTPT"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(DNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-l"><xsl:value-of select="GChu"/></td>
								</tr>
							</xsl:for-each>
							
							<tr>
								<td colspan="10" class="align-l">
								<b>9a. Thông tin đơn vị được ủy quyền tra cứu hóa đơn </b>
								</td>
						</tr>
						<tr>
							<td rowspan="2" class="align-c"><b>STT</b></td>
							<td colspan="2" rowspan="2" class="align-c"><b>Tên đơn vị</b></td>
							<td rowspan="2" class="align-c"><b>Mã số thuế</b></td>
							<td rowspan="2" class="align-c"><b>Hóa đơn bán ra/ mua vào</b></td>
							<td colspan="2" class="align-c"><b>Thời điểm lập hóa đơn</b></td>
							<td colspan="2" class="align-c"><b>Thời gian được ủy quyền</b></td>
							<td rowspan="2" class="align-c"><b>Ghi chú</b></td>					   						   						   						   						   
						</tr>
						<tr>
								<td class="align-c"><b>Từ ngày</b></td>
								<td class="align-c"><b>Đến ngày</b></td>
								<td class="align-c"><b>Từ ngày</b></td>
								<td class="align-c"><b>Đến ngày</b></td>
						</tr>
							<xsl:for-each select="TKhai/DLTKhai/NDTKhai/TTDVDUQTCuu/DVDUQTCuu">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td colspan="2" class="align-l"><xsl:value-of select="TDVi"/></td>
								  <td class="align-l"><xsl:value-of select="MST"/></td>
								  <td class="align-l">
								<xsl:if test="HDBRMVao='1'">Hóa đơn bán ra</xsl:if>
								<xsl:if test="HDBRMVao='2'">Hóa đơn mua vào</xsl:if>
								<xsl:if test="HDBRMVao='3'">Tất cả</xsl:if>
								
								</td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TDLHDTNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TDLHDDNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TGUQTNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TGUQDNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-l"><xsl:value-of select="GChu"/></td>
								</tr>
							</xsl:for-each>
						<tr>
								<td colspan="10" class="align-l">
								<b>10. Đề nghị tạm ngừng sử dụng hóa đơn điện tử</b><br/>
								Trong quá trình sử dụng hóa đơn điện tử, chúng tôi xin phép tạm ngừng sử dụng hóa đơn điện tử cụ thể như sau:<br/>
								</td>
								<br/>
						</tr>
						<tr>
							<td rowspan="2" class="align-c"><b>STT</b></td>
							<td colspan="2" class="align-c"><b>Thời gian tạm ngừng sử dụng hóa đơn điện tử</b></td>
							<td colspan="4" class="align-c"><b>Tổ chức cung cấp dịch vụ</b></td>
							<td rowspan="2" colspan="2" class="align-c"><b>Số sê-ri chứng thư</b></td>
							<td rowspan="2" class="align-c"><b>Ghi chú</b></td>					   						   						   						   						   
						</tr>
						<tr>
								<td class="align-c"><b>Từ ngày</b></td>
								<td class="align-c"><b>Đến ngày</b></td>
								<td class="align-c"><b>Mã số thuế</b></td>
								<td colspan="3" class="align-c"><b>Tên</b></td>
								
						</tr>
							<xsl:for-each select="TKhai/DLTKhai/NDTKhai/TTTNSDung/TNSDung">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(DNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-l"><xsl:value-of select="MSTTCGP"/></td>
								  <td colspan="3" class="align-l"><xsl:value-of select="TTCGP"/></td>
								  <td colspan="2" class="align-l"><xsl:value-of select="Seri"/></td>
								  <td class="align-l"><xsl:value-of select="GChu"/></td>
								</tr>
							</xsl:for-each>
						<tr>
								<td colspan="10" class="align-l">
								<b>11. Đăng ký tích hợp hóa đơn điện tử với chứng từ điện tử</b>
								</td>
						</tr>
						<tr>
						    <td rowspan="2" class="align-c"><b>STT</b></td>
						    <td rowspan="2" class="align-c"><b>Tên loại hóa đơn tích hợp</b></td>
							<td rowspan="2" class="align-c"><b>Ký hiệu mẫu hóa đơn tích hợp</b></td>
							<td rowspan="2" class="align-c"><b>Ký hiệu hóa đơn tích hợp</b></td>
							<td colspan="2" class="align-c"><b>Tên tổ chức được hoặc nhận tích hợp hóa đơn</b></td>
							<td rowspan="2" class="align-c"><b>Mục đích tích hợp</b></td>
							<td colspan="2" class="align-c"><b>Thời hạn tích hợp</b></td>
							<td rowspan="2" class="align-c"><b>Ghi chú</b></td>				   						   						   						   						   
						</tr>
						<tr>
								<td class="align-c"><b>Mã số thuế</b></td>
								<td class="align-c"><b>Tên</b></td>
								<td class="align-c"><b>Từ ngày</b></td>
								<td class="align-c"><b>Đến ngày</b></td>
						</tr>
						<tr>
						   <td class="align-c">(1)</td>
						   <td class="align-c">(2)</td>
						   <td class="align-c">(3)</td>
						   <td class="align-c">(4)</td>
						   <td class="align-c">(5)</td>
						   <td class="align-c">(6)</td>
						   <td class="align-c">(7)</td>
						   <td class="align-c">(8)</td>
						   <td class="align-c">(9)</td>
						   <td class="align-c">(10)</td>							   
						</tr>
						<xsl:for-each select="TKhai/DLTKhai/NDTKhai/TTDKTH/DKTH">
							<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-l"><xsl:value-of select="TLHDon"/></td>
								  <td class="align-l"><xsl:value-of select="KHMSHDon"/></td>
								  <td class="align-l"><xsl:value-of select="KHHDon"/></td>
								  <td class="align-l"><xsl:value-of select="MST"/></td>
								  <td class="align-l"><xsl:value-of select="Ten"/></td>
								  <td class="align-l"><xsl:value-of select="MDich"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(DNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-l"><xsl:value-of select="GChu"/></td>
								</tr>
						</xsl:for-each>





						
						
				</table> 
				
			</div>		
		</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_01_DKTD_HDDT"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
 	</xsl:template>		
</xsl:stylesheet>