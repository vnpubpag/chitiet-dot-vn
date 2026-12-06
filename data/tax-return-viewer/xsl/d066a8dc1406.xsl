<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_06_DN_PSDT_TT91">
		<xsl:param name="MSo"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<div style="width:100%;text-align:center">
				<table style="width:100%">
				<tr>
					<td/>
					<td style="vertical-align: top;" align="top">
						<div class="bieu_mau_div" style="width: 30%; float: right;">
							<div>Mẫu số: <b>
									<xsl:value-of select="$MSo"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
				</table><br/>
				<table class="ttinnnt_table" style="width:100%">
					<tr>
						<td style="width:100%;text-align:center;" colspan="2">
							<br/><b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
							<br/>-------------------------
						</td>
						<!--					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top" data-ix-endtag="1"/>-->
					</tr>
					<tr>
						<td colspan="2" style="text-align:center">
							<b class="tentkhai">ĐỀ NGHỊ CẤP HÓA ĐƠN ĐIỆN TỬ CÓ MÃ CỦA CƠ QUAN THUẾ</b>
							<br/>
							<span>(Theo từng lần phát sinh)</span>
						</td>
					</tr>
				</table>
				<table class="ttinnnt_table" style="width:100%; text-align:center">
					<tr>
						<td class="align-c" colspan="2" style="width:100%; text-align:center;">
							<xsl:if test="DNghi/DLDNghi/TTChung/HThuc ='1'">
								<i>[01] Cấp mới : [X]     [02] Điều chỉnh : [ ]      [03] Thay thế  : [ ] </i>
							</xsl:if>
							<xsl:if test="DNghi/DLDNghi/TTChung/HThuc ='2'">
								<i>[01] Cấp mới : [ ]     [02] Điều chỉnh : [X]      [03] Thay thế  : [ ]  </i>
							</xsl:if>
							<xsl:if test="DNghi/DLDNghi/TTChung/HThuc ='3'">
								<i>[01] Cấp mới : [ ]     [02] Điều chỉnh : [ ]      [03] Thay thế  : [X]  </i>
							</xsl:if>
						</td>
					</tr>
					<tr>
						<td class="align-c" colspan="2" style="width:100%; text-align:center;">
							Kính gửi: <xsl:value-of select="DNghi/DLDNghi/TTChung/TCQT"/>
						</td>
					</tr>
					<br/>
					<tr>
						<td colspan="2" class="align-l">
							<b>I. TỔ CHỨC, CÁ NHÂN ĐỀ NGHỊ CẤP HÓA ĐƠN THEO TỪNG LẦN PHÁT SINH</b>
						</td>
					</tr>
					<tr>
						<td colspan="2" class="align-l">
							1. Tên tổ chức, cá nhân: <xsl:value-of select="DNghi/DLDNghi/TTChung/TTCCNhan"/>
						</td>
					</tr>
					<tr>
						<td colspan="1" class="align-l">
							2. Mã số thuế: <xsl:value-of select="DNghi/DLDNghi/TTChung/MST"/>
						</td>
						<td colspan="1" class="align-l">
							Mã số QHVNS (nếu có): <xsl:value-of select="DNghi/DLDNghi/TTChung/MDVQHNSach"/>
						</td>
					</tr>
					<tr>
						<td colspan="2" class="align-l">
							3. Địa chỉ liên hệ: <xsl:value-of select="DNghi/DLDNghi/TTChung/DCLHe"/>
						</td>
					</tr>
					<tr>
						<td colspan="1" class="align-l">
							    Địa chỉ thư điện tử: <xsl:value-of select="DNghi/DLDNghi/TTChung/DCTDTu"/>
						</td>
						<td class="align-l" colspan="1">
							Điện thoại liên hệ: <xsl:value-of select="DNghi/DLDNghi/TTChung/DTLHe"/>
						</td>
					</tr>
					<tr>
						<td colspan="2" class="align-l">
							4. Số Quyết định thành lập tổ chức (nếu có): <xsl:value-of select="DNghi/DLDNghi/TTChung/SQDTLap"/>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="1">
							    Cấp ngày: <xsl:value-of select="ihtkk:stringDatetime(DNghi/DLDNghi/TTChung/NCQDTLap,'dd/mm/yyyy')"/>
						</td>
						<td colspan="1" class="align-l">
							Cơ quan cấp: <xsl:value-of select="DNghi/DLDNghi/TTChung/CQCQDTLap"/>
						</td>
					</tr>

					<tr>
						<td colspan="2" class="align-l">
							5. Tên người đại diện theo pháp luật hoặc chủ doanh nghiệp hoặc đại diện hộ kinh doanh, cá nhân kinh doanh:
							<xsl:value-of select="DNghi/DLDNghi/TTChung/TNDDPLuat"/>
						</td>
					</tr>
					<tr>
						<td colspan="2" class="align-l">
							6. Số định danh cá nhân/Hộ chiếu của người đại diện theo pháp luật hoặc chủ doanh nghiệp hoặc đại diện hộ kinh doanh, cá nhân kinh doanh:
							<xsl:choose>
								<xsl:when test="DNghi/DLDNghi/TTChung/CCCD">
									<xsl:value-of select="DNghi/DLDNghi/TTChung/CCCD"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="DNghi/DLDNghi/TTChung/SHChieu"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="1">
							    Ngày cấp: <xsl:value-of select="ihtkk:stringDatetime(DNghi/DLDNghi/TTChung/NgCap,'dd/mm/yyyy')"/>
						</td>
						<td class="align-l" colspan="1">
							Nơi cấp: <xsl:value-of select="DNghi/DLDNghi/TTChung/NCap"/>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2">
							7. Mã hồ sơ (nếu có): <xsl:value-of select="DNghi/DLDNghi/TTChung/MHSo"/>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2">
							8. Mã số thuế tổ chức thi hành án: <xsl:value-of select="DNghi/DLDNghi/TTChung/MSTDVTHA"/>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2">
							9. Tên tổ chức thi hành án: <xsl:value-of select="DNghi/DLDNghi/TTChung/TenDVTHA"/>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2">
							10. Địa chỉ thư điện tử tổ chức thi hành án: <xsl:value-of select="DNghi/DLDNghi/TTChung/DCTDTuTHA"/>
						</td>
					</tr>
				</table>
			</div>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_06_DN_PSDT">
	<xsl:variable name="kskthue" select="DNghi/DLDNghi/TTChung"/>
	<span>
		<br/><b>Chúng tôi xin cam kết:</b>
	</span>
	<div>- Các kê khai trên là hoàn toàn đúng sự thật, nếu khai sai hoặc không đầy đủ thì cơ quan thuế có quyền từ chối cấp hóa đơn.</div>
	<div>- Quản lý hóa đơn đúng quy định của Nhà nước. Nếu vi phạm chúng tôi xin hoàn toàn chịu trách nhiệm trước pháp luật.</div>
	<div class="footer_div">
		<table style="width:100%; float:right;">
			<tr>
				<td width="25%">
					<b/>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
					<i>
						<br/><br/><br/><xsl:value-of select="$kskthue/DDanh"/>,                   ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/NLap,'dd')"/>                   tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/NLap,'mm')"/>                   năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/NLap,'yyyy')"/>
					</i>
				</td>
			</tr>
			<tr>
				<td width="25%"/>
				<td colspan="1" width="30%">
					<!-- <xsl:value-of select="$kskthue/TDLThue"/> -->
				</td>
				<td width="50%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc ĐẠI ĐIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
					<br/><i>Chữ ký số, chữ ký điện tử của người nộp thuế</i>
				</td>
			</tr>
			<tr>
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				<td width="25%"/>
				<td width="30%"/>
				<td colspan="1" width="35%" class="align-c"/>
			</tr>
		</table>
	</div>
</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="ndtkhaihddt" select="DNghi/DLDNghi/NDDNghi"/>
	<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 91/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
	  <xsl:call-template name="tkhaiHeader_06_DN_PSDT_TT91">
		<xsl:with-param name="MSo" select="'06/ĐN-PSĐT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
				<br/>
			<xsl:if test="DNghi/DLDNghi/TTChung/HThuc='1'">
				<tr>
					<td colspan="3"><b>II. DOANH THU PHÁT SINH TỪ HOẠT ĐỘNG BÁN HÀNG HÓA, CUNG ỨNG DỊCH VỤ</b></td>
				</tr>
				<br/>
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>MST</b></td>
						   <td class="align-c"><b>Mã số QHVNS</b></td>
							<td class="align-c"><b>Tên người mua</b></td>
							<td class="align-c"><b>Địa chỉ người mua</b></td>
							<td class="align-c"><b>Số, ngày hợp đồng mua bán hàng hóa, dịch vụ</b></td>
							<td class="align-c"><b>Tên hàng hóa, dịch vụ</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Đơn giá</b></td>
							<td class="align-c"><b>Thành tiền</b></td>					   						   						   						   						   
						 </tr>
						 <tr>
						   <td class="align-c">(1)</td>
						   <td colspan="2" class="align-c">(2)</td>
						  
						   <td class="align-c">(3)</td>
						   <td class="align-c">(4)</td>
						   <td class="align-c">(5)</td>
						   <td class="align-c">(6)</td>
						   <td class="align-c">(7)</td>						   
						   <td class="align-c">(8)</td>	
						   <td class="align-c">(9)</td>
						 </tr>	
							<xsl:for-each select="DNghi/DLDNghi/NDDNghi/NDDTPSinh/DSDLieu/DLieu">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-c"><xsl:value-of select="MST"/></td>
								  <td class="align-c"><xsl:value-of select="MDVQHNSach"/></td>
								  <td class="align-l"><xsl:value-of select="Ten"/></td>
								  <td class="align-l"><xsl:value-of select="DChi"/></td>
								  <td class="align-c"><xsl:value-of select="SHDong"/>, <xsl:value-of select="ihtkk:stringDatetime(NHDong,'dd/mm/yyyy')"/></td>
								  <td class="align-l"><xsl:value-of select="THHDVu"/></td>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(SLuong)"/></td>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(DGia)"/></td>
	      						  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThTien)"/></td>			
								 </tr>
							</xsl:for-each>	
							<tr>
								<td colspan="09" class="align-l">
									<b>          Tổng doanh thu phát sinh</b>
								</td>
								<td class="align-r">
									<b><xsl:value-of select="ihtkk:formatNumber(DNghi/DLDNghi/NDDNghi/NDDTPSinh/DThu/TgDTPSinh)"/></b>
								</td>
							</tr>
					</table>
				<br/>
				<tr>
					<td colspan="3"><b>III. Thông tin về tài khoản ngân hàng của tổ chức, cá nhân đề nghị cấp hóa đơn theo từng lần phát sinh trong trường hợp đang bị cưỡng chế nợ thuế bằng biện pháp ngừng sử dụng hóa đơn</b></td>
				</tr>
				<br/>
				<table style="width:100%; text-align:center">
					<tr>
						<td colspan="2" class="align-l">
							1. Tên tài khoản:: <xsl:value-of select="DNghi/DLDNghi/NDDNghi/TTTKNHang/STKNHang"/>
						</td>
					</tr>
					<tr>
						<td colspan="2" class="align-l">
							2. Số tài khoản: <xsl:value-of select="DNghi/DLDNghi/NDDNghi/TTTKNHang/TTKNHang"/>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2">
							3. Nơi mở tài khoản: <xsl:value-of select="DNghi/DLDNghi/NDDNghi/TTTKNHang/NMTKNHang"/>
						</td>
					</tr>
				</table>	
			</xsl:if>
			<xsl:if test="DNghi/DLDNghi/TTChung/HThuc != '1'">
				<tr>
					<td colspan="3"><b>II. Thông tin về tài khoản ngân hàng của tổ chức, cá nhân đề nghị cấp hóa đơn theo từng lần phát sinh trong trường hợp đang bị cưỡng chế nợ thuế bằng biện pháp ngừng sử dụng hóa đơn</b></td>
				</tr>
				<br/>
				<table style="width:100%; text-align:center">
					<tr>
						<td colspan="2" class="align-l">
							1. Tên tài khoản:: <xsl:value-of select="DNghi/DLDNghi/NDDNghi/TTTKNHang/STKNHang"/>
						</td>
					</tr>
					<tr>
						<td colspan="2" class="align-l">
							2. Số tài khoản: <xsl:value-of select="DNghi/DLDNghi/NDDNghi/TTTKNHang/TTKNHang"/>
						</td>
					</tr>
					<tr>
						<td class="align-l" colspan="2">
							3. Nơi mở tài khoản: <xsl:value-of select="DNghi/DLDNghi/NDDNghi/TTTKNHang/NMTKNHang"/>
						</td>
					</tr>
				</table>	
				<br/>
				<tr>
					<td><b>III. THÔNG TIN HÓA ĐƠN ĐIỀU CHỈNH/THAY THẾ</b></td>
				</tr>
				<br/>
				<tr>
					<td><b>1. Thông tin hóa đơn bị điều chỉnh/thay thế</b></td>
				</tr>
				<br/>
				<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>MST</b></td>
						   <td class="align-c"><b>Mã số QHVNS</b></td>		
						   <td class="align-c"><b>Tên người mua</b></td>
							<td class="align-c"><b>Mã hồ sơ</b></td>
							<td class="align-c"><b>Ký hiệu hóa đơn, ký hiệu mẫu số hóa đơn</b></td>
							<td class="align-c"><b>Số hóa đơn</b></td>
							<td class="align-c"><b>Ngày hóa đơn</b></td>
							<td class="align-c"><b>Số, ngày hợp đồng mua bán hàng hóa, dịch vụ</b></td>
							<td class="align-c"><b>Tên hàng hóa, dịch vụ</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Đơn giá</b></td>
							<td class="align-c"><b>Thành tiền</b></td>
							<td class="align-c"><b>Thuế suất thuế GTGT</b></td>
						 </tr>
						 <tr>
						   <td class="align-c">(1)</td>
						   <td colspan="2" class="align-c">(2)</td>
						   
						   <td class="align-c">(3)</td>
						   <td class="align-c">(4)</td>
						   <td class="align-c">(5)</td>
						   <td class="align-c">(6)</td>
						   <td class="align-c">(7)</td>						   
						   <td class="align-c">(8)</td>
						   <td class="align-c">(9)</td>						   
						   <td class="align-c">(10)</td>
							<td class="align-c">(11)</td>
							<td class="align-c">(12)</td>
							<td class="align-c">(13)</td>
							
						 </tr>	
							<xsl:for-each select="DNghi/DLDNghi/NDDNghi/TTHDDCTThe/TTHDBDCTThe">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-c"><xsl:value-of select="MST"/></td>
								  <td class="align-c"><xsl:value-of select="MDVQHNSach"/></td>
								  <td class="align-l"><xsl:value-of select="TNMua"/></td>
								  <td class="align-c"><xsl:value-of select="MHSo"/></td>
								  <td class="align-c"><xsl:value-of select="KHHDon"/>, <xsl:value-of select="KHMSHDon"/></td>
								  <td class="align-c"><xsl:value-of select="SHDon"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(NHDon,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="SHDong"/>, <xsl:value-of select="ihtkk:stringDatetime(NHDong,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="HDBDCTThe/THHDVu"/></td>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(HDBDCTThe/SLuong)"/></td>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(HDBDCTThe/DGia)"/></td>
	      						  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(HDBDCTThe/ThTien)"/></td>	
								  <td class="align-c"><xsl:value-of select="HDBDCTThe/TSuat"/></td>
								 </tr>
							</xsl:for-each>
				</table>
				<br/>
				<tr>
					<td colspan="3"><b>2. Nội dung cần điều chỉnh/thay thế</b></td>
				</tr>
				<br/>
				<table class="tkhai_table">
					<xsl:for-each select="DNghi/DLDNghi/NDDNghi/TTHDDCTThe/DSNDDCTThe/NDDCTThe">
					<xsl:variable name="currentRows1" select="position()"/>
						<tr>
							<td class="align-c"><b>Chỉ tiêu cần điều chỉnh/thay thế</b></td>
							<td class="align-c"><b>Thông tin điều chỉnh/thay thế</b></td>
						</tr>
						<tr>
							<td class="align-l">Tên hàng hóa, dịch vụ</td>
							<td class="align-l"><xsl:value-of select="THHDVu"/></td>
						</tr>
						<tr>
							<td class="align-l">Đơn vị tính</td>
							<td class="align-l"><xsl:value-of select="DVTinh"/></td>
						</tr>
						<tr>
							<td class="align-l">Số lượng</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(SLuong)"/></td>
						</tr>
						<tr>
							<td class="align-l">Đơn giá</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(DGia)"/></td>
						</tr>
						<tr>
							<td class="align-l">Thuế suất (Thuế suất thuế GTGT)</td>
							<td class="align-l"><xsl:value-of select="TSuat"/></td>
						</tr>
						<tr>
							<td class="align-l"><b><i>Thành tiền (Thành tiền chưa có thuế GTGT)</i></b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThTien)"/></td>
						</tr>
						<tr>
							<td class="align-l">Tiền thuế (Tiền thuế GTGT)</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(TThue)"/></td>
						</tr>
						<tr>
							<td class="align-l"><b><i>Tổng tiền có thuế (Tổng tiền có thuế GTGT)</i></b></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(TgTCThue)"/></td>
						</tr>
						<tr>
							<td class="align-l"><b>Chỉ tiêu khác</b></td>
							<td class="align-l"><xsl:value-of select="TTKhac"/></td>
						</tr>
					</xsl:for-each>
				</table>
				<br/>
				<tr>
					<td colspan="3"><b>3. Thông tin số thuế</b></td>
				</tr>
				<br/>
				<table class="tkhai_table">
						 <tr>
							<td rowspan="2" class="align-c"><b>STT</b></td>
							<td rowspan="2" class="align-c"><b>Mã hồ sơ</b></td>
							<td rowspan="2" class="align-c"><b>Ký hiệu hóa đơn, ký hiệu mẫu số hóa đơn</b></td>
							<td rowspan="2" class="align-c"><b>Số hóa đơn</b></td>
							<td rowspan="2" class="align-c"><b>Ngày hóa đơn</b></td>
							<td colspan="4" class="align-c"><b>Số thuế đã nộp (*)</b></td>
							<td colspan="4" class="align-c"><b>Số thuế điều chỉnh</b></td>
						 </tr>
						 <tr>
								<td class="align-c"><b>Thuế GTGT</b></td>
								<td class="align-c"><b>Thuế TNDN</b></td>
								<td class="align-c"><b>Thuế TNCN</b></td>
								<td class="align-c"><b>Thuế khác (nếu có)</b></td>
								<td class="align-c"><b>Thuế GTGT</b></td>
								<td class="align-c"><b>Thuế TNDN</b></td>
								<td class="align-c"><b>Thuế TNCN</b></td>
								<td class="align-c"><b>Thuế khác (nếu có)</b></td>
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
						   <td class="align-c">(11)</td>	
						   <td class="align-c">(11)</td>
							<td class="align-c">(12)</td>							
						 </tr>	
							<xsl:for-each select="DNghi/DLDNghi/NDDNghi/TTHDDCTThe/TTSThue/HDon">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-c"><xsl:value-of select="MHSo"/></td>
								  <td class="align-c"><xsl:value-of select="KHHDon"/>, <xsl:value-of select="KHMSHDon"/></td>
								  <td class="align-c"><xsl:value-of select="SHDon"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(NHDon,'dd/mm/yyyy')"/></td>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(TGTGTDNop)"/></td>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThTNDNDNop)"/></td>
	      						  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThTNCNDNop)"/></td>	
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThKDNop)"/></td>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(TGTGTDChinh)"/></td>
	      						  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThTNDNDChinh)"/></td>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ThTNCNDChinh)"/></td>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(TKDChinh)"/></td>
								 </tr>
							</xsl:for-each>
				</table>
			</xsl:if>
			
				
			</div>	
		</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_06_DN_PSDT"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
 	</xsl:template>		
</xsl:stylesheet>