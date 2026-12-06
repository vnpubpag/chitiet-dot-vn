<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_CNKD">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:80%;text-align:center"/>
					<td style="width:20% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
			</table>
			<div style="width:100%;padding-top: 10pt;text-align:center">
			<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
			<br/>────────────<br/></div>
			
			<div style="width:100%;padding-top: 10pt;text-align:center"><b>TỜ KHAI THUẾ ĐỐI VỚI HỘ KINH DOANH, CÁ NHÂN KINH DOANH</b><br/>
			<i>(Áp dụng cho hộ kinh doanh, cá nhân kinh doanh có doanh thu năm trên 500 triệu đồng)</i>
			</div>
			
			<div>
				<div style="padding-top: 10pt;text-align:justify">
					<label class="align-l">
						<xsl:if test="$tkchinh/Header/nopThueTNCNDoanhThu='true' or $tkchinh/Header/nopThueTNCNDoanhThu='1'">
						<span style="font-family: Courier, monospace; position: relative; top: -2px;">[X]</span> Hộ kinh doanh, cá nhân kinh doanh thuộc đối tượng nộp thuế TNCN trên doanh thu tính thuế
						</xsl:if>
						<xsl:if test="$tkchinh/Header/nopThueTNCNDoanhThu='false' or $tkchinh/Header/nopThueTNCNDoanhThu='0'">
						<span style="font-family: Courier, monospace; position: relative; top: -2px;">[ ]</span> Hộ kinh doanh, cá nhân kinh doanh thuộc đối tượng nộp thuế TNCN trên doanh thu tính thuế
						</xsl:if>
					</label>
				</div>
				<div style="padding-top: 6pt;text-align:justify">
					<label class="align-l">
						<xsl:if test="$tkchinh/Header/nopThueTNCNThunhapTinhThue='true' or $tkchinh/Header/nopThueTNCNThunhapTinhThue='1'">
						<span style="font-family: Courier, monospace; position: relative; top: -2px;">[X]</span> Hộ kinh doanh, cá nhân kinh doanh thuộc đối tượng nộp thuế TNCN trên thu nhập tính thuế
						</xsl:if>
						<xsl:if test="$tkchinh/Header/nopThueTNCNThunhapTinhThue='false' or $tkchinh/Header/nopThueTNCNThunhapTinhThue='0'">
						<span style="font-family: Courier, monospace; position: relative; top: -2px;">[ ]</span> Hộ kinh doanh, cá nhân kinh doanh thuộc đối tượng nộp thuế TNCN trên thu nhập tính thuế
						</xsl:if>
					</label>
				</div>
				<div style="padding-top: 6pt;text-align:justify">
					<label class="align-l">
						<xsl:if test="$tkchinh/Header/hoatDongTMDT='true' or $tkchinh/Header/hoatDongTMDT='1'">
						<span style="font-family: Courier, monospace; position: relative; top: -2px;">[X]</span> Hộ kinh doanh, cá nhân kinh doanh chỉ có hoạt động kinh doanh trên nền tảng thương mại điện tử, nền tảng số khác không có chức năng đặt hàng trực tuyến và chức năng thanh toán
						</xsl:if>
						<xsl:if test="$tkchinh/Header/hoatDongTMDT='false' or $tkchinh/Header/hoatDongTMDT='0'">
						<span style="font-family: Courier, monospace; position: relative; top: -2px;">[ ]</span> Hộ kinh doanh, cá nhân kinh doanh chỉ có hoạt động kinh doanh trên nền tảng thương mại điện tử, nền tảng số khác không có chức năng đặt hàng trực tuyến và chức năng thanh toán
						</xsl:if>
					</label>
				</div>
				<div style="padding-top: 6pt;text-align:justify">
					<label class="align-l">
						<xsl:if test="$tkchinh/Header/hoatDongKhac='true' or $tkchinh/Header/hoatDongKhac='1'">
						<span style="font-family: Courier, monospace; position: relative; top: -2px;">[X]</span> Hộ kinh doanh, cá nhân kinh doanh khai các loại thuế khác (thuế TTĐB, thuế tài nguyên, thuế/phí bảo vệ môi trường)
						</xsl:if>
						<xsl:if test="$tkchinh/Header/hoatDongKhac='false' or $tkchinh/Header/hoatDongKhac='0'">
						<span style="font-family: Courier, monospace; position: relative; top: -2px;">[ ]</span> Hộ kinh doanh, cá nhân kinh doanh khai các loại thuế khác (thuế TTĐB, thuế tài nguyên, thuế/phí bảo vệ môi trường)
						</xsl:if>
					</label>
				</div>
				<div style="padding-top: 6pt;text-align:justify">
					<label class="align-l">
						<xsl:if test="$tkchinh/Header/hoatDongLPS='true' or $tkchinh/Header/hoatDongLPS='1'">
						<span style="font-family: Courier, monospace; position: relative; top: -2px;">[X]</span> Trường hợp đề nghị cấp hóa đơn điện tử có mã của cơ quan thuế theo lần phát sinh
						</xsl:if>
						<xsl:if test="$tkchinh/Header/hoatDongLPS='false' or $tkchinh/Header/hoatDongLPS='0'">
						<span style="font-family: Courier, monospace; position: relative; top: -2px;">[ ]</span> Trường hợp đề nghị cấp hóa đơn điện tử có mã của cơ quan thuế theo lần phát sinh
						</xsl:if>
					</label>
				</div>
			</div>
			
			<div style="padding-top: 6pt">
				<table width="100%">
					<tr>
						<td style="width:30%">          <b>[01]</b> Kỳ tính thuế:</td>
						<td class="align-l" style="width:70%">
							<xsl:if test="$kieuKy='M'">
								[01a] <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
								[01b] Quý  năm<br/>
								[01c] Lần phát sinh<br/>
							</xsl:if>
							<xsl:if test="$kieuKy='Q'">
								[01a] Tháng  năm<br/>
								[01b] <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
								[01c] Lần phát sinh<br/>
							</xsl:if>
							<xsl:if test="$kieuKy='D'">
								[01a] Tháng  năm<br/>
								[01b] Quý  năm<br/>
								[01c] Lần phát sinh <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
							</xsl:if>
						</td>
					</tr>
					<tr/>
					<tr>
						<td class="align-l">          <b>[02] </b>Lần đầu:
							<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">☒</xsl:if>
							<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">☐</xsl:if>
						</td>
						<td class="align-l"><b>[03] </b>Bổ sung lần thứ:
							<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'"><xsl:value-of select="$ttkthue/TKhaiThue/soLan"/></xsl:if>
						</td>
					</tr>	
				</table>
			</div>
			
			<div style="padding-top: 10pt">
				<table class="ttinnnt_table">
					<tr>
						<td>          <b>[04] Người nộp thuế: </b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[06] Tổ chức/cá nhân khai, nộp thuế thay theo ủy quyền (nếu có): </b> <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct7_ten"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[06.1]</b> Mã số thuế:  <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct7_1_ma"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[06.2]</b> Văn bản ủy quyền (nếu có): Số <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct7_2_so"/> 
						ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ToChucNopThueThay/ct7_2_ngay,'dd')"/> 
						tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ToChucNopThueThay/ct7_2_ngay,'mm')"/> 
						năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ToChucNopThueThay/ct7_2_ngay,'yyyy')"/></td>
					</tr>
					<tr/>
					<xsl:if test="not($ttkthue/DLyThue)">
						<tr>
							<td>          <b>[07] Tên đại lý thuế (nếu có):</b></td>
						</tr>
						<tr/>
						<tr>
							<td>          <b>[07.1]</b> Mã số thuế:</td>
						</tr>
					</xsl:if>
					<xsl:if test="$ttkthue/DLyThue">
						<tr>
							<td>          <b>[07] Tên đại lý thuế (nếu có): </b> <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
							</td>
						</tr>
						<tr/>
						<tr>
							<td>          <b>[07.1]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td>
						</tr>
					</xsl:if>
				</table>
			</div>
		</div>			
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_CNKD">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<div class="footer_div">
	<table style="width:100%">
			<tr>
				<td width="35%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td width="65%" class="align-c">
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td>
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
				<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i>(Ký, ghi rõ họ tên/ Ký điện tử)</i>
				</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
				<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				<td/>
				<td class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
	</div>
	<tr>
	                <td><i><b><u>Ghi chú:</u></b></i></td>
					<br/>
					TNCN: Thu nhập cá nhân
					<br/>
					GTGT: Giá trị gia tăng
					<br/>
					TTĐB: Tiêu thụ đặc biệt
					<br/>
					BVMT: Bảo vệ môi trường
					<br/>
					- Chỉ tiêu [01a]: dành cho hộ kinh doanh, cá nhân kinh doanh có doanh thu năm trên 50 tỷ đồng.
					<br/>
					- Chỉ tiêu [01b]: dành cho hộ kinh doanh, cá nhân kinh doanh có doanh thu năm trên 500 triệu đồng đến 50 tỷ đồng.
					<br/>
					- Chỉ tiêu [01c]: dành cho hộ kinh doanh, cá nhân kinh doanh thực hiện khai và nộp thuế trước khi được cơ quan thuế cấp hóa đơn điện tử có mã của cơ quan thuế theo từng lần phát sinh.
					<br/>
					- Số thuế được miễn: là số tiền thuế phát sinh phải nộp được miễn theo mức quy định của Chính phủ.
					<br/>
					- Trường hợp hộ kinh doanh, cá nhân kinh doanh nộp thuế thu nhập cá nhân theo phương pháp thuế suất nhân (x) với doanh thu tính thuế thì hộ kinh doanh, cá nhân kinh doanh kê khai doanh thu và số thuế giá trị gia tăng, thuế thu nhập cá nhân phải nộp theo từng địa điểm kinh doanh. 
					<br/>
					- Trường hợp hộ kinh doanh, cá nhân kinh doanh nộp thuế thu nhập cá nhân theo phương pháp thu nhập tính thuế nhân (x) với thuế suất thì hộ kinh doanh, cá nhân kinh doanh kê khai doanh thu từng địa điểm kinh doanh và thực hiện nộp thuế giá trị gia tăng theo từng địa điểm kinh doanh, tạm nộp thuế thu nhập cá nhân tại trụ sở chính. 
					<br/>
					- Chỉ tiêu [14]: Đối với cá nhân kinh doanh nộp thuế thu nhập cá nhân trên doanh thu tính thuế có nhiều ngành, nghề kinh doanh áp dụng thuế suất thuế thu nhập cá nhân khác nhau, có nhiều địa điểm kinh doanh thì được lựa chọn một (01) ngành, nghề hoặc một (01) địa điểm kinh doanh để áp dụng mức trừ 500 triệu đồng trước khi tính thuế thu nhập cá nhân theo phương án có lợi nhất. Trường hợp ngành, nghề, địa điểm kinh doanh được lựa chọn chưa trừ đủ 500 triệu đồng, cá nhân được tiếp tục lựa chọn thêm ngành, nghề, địa điểm kinh doanh khác để tiếp tục được trừ cho đến khi đủ 500 triệu đồng.
					<br/>
					- Chỉ tiêu [3.1], [3.2]…tại khoản III, mục C: bao gồm khoáng sản và đất đá bóc, đất đá thải (nếu có).
					<br/>
					- Hệ số K tính phí bảo vệ môi trường đối với khai thác khoáng sản thực hiện theo quy định tại Nghị định số 27/2023/NĐ-CP và các văn bản sửa đổi bổ sung (nếu có).	
				</tr>
	
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 18/2026/TT-BTC ngày 05/3/2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_01_CNKD">
		<xsl:with-param name="mauTKhai" select="'01/CNKD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		</xsl:call-template>

		<div style="padding-top: 10pt">          <b>A. KÊ KHAI THÔNG TIN KINH DOANH, DOANH THU</b></div>
		<div style="padding-top: 6pt;padding-bottom: 6pt;text-align: right"><i>Đơn vị tiền: Đồng Việt Nam</i></div>				
		<table class="tkhai_table" style="width:100%">
			<tr>
				<td class="align-c" rowspan="2"><b>STT</b></td>
				<td class="align-c" rowspan="2"><b>Nhóm ngành nghề</b></td>
				<td class="align-c" rowspan="2"><b>Mã Chỉ tiêu</b></td>
				<td class="align-c" colspan="2"><b>Thuế GTGT</b></td>
				<td class="align-c" colspan="3"><b>Thuế TNCN</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>Doanh thu</b></td>
				<td class="align-c"><b>Số thuế phải nộp</b></td>
				<td class="align-c"><b>Doanh thu</b></td>
				<td class="align-c"><b>Doanh thu được trừ để xác định doanh thu tính thuế</b></td>
				<td class="align-c"><b>Số thuế phải nộp</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>[08]</b></td>
				<td class="align-c"><b>[09]</b></td>
				<td class="align-c"><b>[10]</b></td>
				<td class="align-c"><b>[11]</b></td>
				<td class="align-c"><b>[12]</b></td>
				<td class="align-c"><b>[13]</b></td>
				<td class="align-c"><b>[14]</b></td>
				<td class="align-c"><b>[15]</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>I</b></td>
				<td class="align-l" colspan="7"><b>Hoạt động sản xuất, kinh doanh hàng hóa, cung cấp dịch vụ có địa điểm kinh doanh cố định</b></td>
			</tr>
			<xsl:for-each select="$tkchinh/KhaiThueGTGTTNCN/KinhDoanhDiaDiemCoDinh/DoanhThuThueGTGTTNCN">
				<xsl:variable name="currentRows" select="position()"/>
				<tr>
					<td class="align-c"><xsl:value-of select="$currentRows"/></td>
					<td class="align-l" colspan="7">
						<xsl:if test="truSoChinh='true' or truSoChinh='1'">
						Trụ sở kinh doanh: <xsl:value-of select="ma_diaDiemKD"/> - <xsl:value-of select="ten_diaDiemKD"/>; 
						<xsl:value-of select="diaChi_diaDiemKD/diaChi"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_xaPhuong"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_tinh"/>
						</xsl:if>
						<xsl:if test="truSoChinh='false' or truSoChinh='0'">
						Địa điểm kinh doanh: <xsl:value-of select="ma_diaDiemKD"/> - <xsl:value-of select="ten_diaDiemKD"/>; 
						<xsl:value-of select="diaChi_diaDiemKD/diaChi"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_xaPhuong"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_tinh"/>
						</xsl:if>
					</td>
				</tr>
	          	<xsl:for-each select="CTietDoanhThu">
				<xsl:variable name="currentRows1" select="position()"/>
				<tr>
					<td class="align-c"><xsl:value-of select="$currentRows"/>.<xsl:value-of select="$currentRows1"/></td>
					<td class="align-l"><xsl:value-of select="ct09_ten"/></td>
					<td class="align-c"><xsl:value-of select="ct10"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12_soThue)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct15_soThue)"/></td>	
				</tr>
				</xsl:for-each>	       				 
			</xsl:for-each>	
	        <tr>
				<td class="align-c"><b>II</b></td>
				<td colspan="7"><b>Hoạt động kinh doanh trên nền tảng thương mại điện tử, nền tảng số khác không có chức năng đặt hàng trực tuyến và chức năng thanh toán</b></td>
			</tr>
			<xsl:for-each select="$tkchinh/KhaiThueGTGTTNCN/KinhDoanhTMDT/DoanhThuThueGTGTTNCN">
				<xsl:variable name="currentRows" select="position()"/>
				<tr>
					<td class="align-c"><xsl:value-of select="$currentRows"/></td>
					<td class="align-l" colspan="7">
						<xsl:if test="truSoChinh='true' or truSoChinh='1'">
						Trụ sở kinh doanh: <xsl:value-of select="ma_diaDiemKD"/> - <xsl:value-of select="ten_diaDiemKD"/>; 
						<xsl:value-of select="diaChi_diaDiemKD/diaChi"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_xaPhuong"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_tinh"/>
						</xsl:if>
						<xsl:if test="truSoChinh='false' or truSoChinh='0'">
						Địa điểm kinh doanh: <xsl:value-of select="ma_diaDiemKD"/> - <xsl:value-of select="ten_diaDiemKD"/>; 
						<xsl:value-of select="diaChi_diaDiemKD/diaChi"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_xaPhuong"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_tinh"/>
						</xsl:if>
					</td>
				</tr>
	          	<xsl:for-each select="CTietDoanhThu">
				<xsl:variable name="currentRows1" select="position()"/>
				<tr>
					<td class="align-c"><xsl:value-of select="$currentRows"/>.<xsl:value-of select="$currentRows1"/></td>
					<td class="align-l"><xsl:value-of select="ct09_ten"/></td>
					<td class="align-c"><xsl:value-of select="ct10"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12_soThue)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct15_soThue)"/></td>	
				</tr>
				</xsl:for-each>	 
			</xsl:for-each>
			<tr>
				<td class="align-c"><b>III</b></td>
				<td colspan="7"><b>Hoạt động đã cấp hóa đơn điện tử có mã của cơ quan thuế theo từng lần phát sinh</b></td>
			</tr>
			<xsl:for-each select="$tkchinh/KhaiThueGTGTTNCN/KinhDoanhLPS/DoanhThuThueGTGTTNCN">
				<xsl:variable name="currentRows" select="position()"/>
				<tr>
					<td class="align-c"><xsl:value-of select="$currentRows"/></td>
					<td class="align-l" colspan="7">
						Địa điểm kinh doanh: <xsl:value-of select="ma_diaDiemKD"/> - <xsl:value-of select="ten_diaDiemKD"/>; 
						<xsl:value-of select="diaChi_diaDiemKD/diaChi"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_xaPhuong"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_tinh"/>
					</td>
				</tr>
	          	<xsl:for-each select="CTietDoanhThu">
				<xsl:variable name="currentRows1" select="position()"/>
				<tr>
					<td class="align-c"><xsl:value-of select="$currentRows"/>.<xsl:value-of select="$currentRows1"/></td>
					<td class="align-l"><xsl:value-of select="ct09_ten"/></td>
					<td class="align-c"><xsl:value-of select="ct10"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12_soThue)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct15_soThue)"/></td>	
				</tr>
				</xsl:for-each>	 
			</xsl:for-each>
			<tr>
				<td class="align-c"><b>IV</b></td>
				<td class="align-l"><b>Tổng cộng</b></td>
				<td class="align-c"><b>[16]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/TongCongCT16/tongCT11)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/TongCongCT16/tongCT12)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/TongCongCT16/tongCT13)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/TongCongCT16/tongCT14)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/TongCongCT16/tongCT15)"/></td>	
			</tr>
			<tr>
				<td class="align-c"><b>V</b></td>
				<td class="align-l"><b>Số thuế được miễn</b></td>
				<td class="align-c"><b>[17]</b></td>
				<td class="align-r"/>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/SoThueMienCT17/soThueDuocMienCT12)"/></td>
				<td class="align-r"/>
				<td class="align-r"/>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/SoThueMienCT17/soThueDuocMienCT15)"/></td>	
			</tr>
			<tr>
				<td class="align-c"><b>VI</b></td>
				<td class="align-l"><b>Số thuế còn phải nộp</b></td>
				<td class="align-c"><b>[18]</b></td>
				<td class="align-r"/>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/SoThueConPhaiNopCT18/soThueGTGT_ct12)"/></td>
				<td class="align-r"/>
				<td class="align-r"/>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/SoThueConPhaiNopCT18/soThueTNCN_ct15)"/></td>	
			</tr>
	    </table>
			
		<div style="padding-top: 15pt">          <b>B. KÊ KHAI THUẾ TIÊU THỤ ĐẶC BIỆT</b></div>
		<div style="padding-top: 6pt;padding-bottom: 6pt;text-align: right"><i>Đơn vị tiền: Đồng Việt Nam</i></div>	
		<table class="tkhai_table" style="width:100%">
			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Hàng hóa, dịch vụ chịu thuế TTĐB</b></td>
				<td class="align-c"><b>Mã chỉ tiêu</b></td>
				<td class="align-c"><b>Đơn vị tính</b></td>
				<td class="align-c"><b>Doanh thu tính thuế TTĐB</b></td>
				<td class="align-c"><b>Thuế suất</b></td>
				<td class="align-c"><b>Số thuế phải nộp</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>(1)</b></td>
				<td class="align-c"><b>(2)</b></td>
				<td class="align-c"><b>(3)</b></td>
				<td class="align-c"><b>(4)</b></td>
				<td class="align-c"><b>(5)</b></td>
				<td class="align-c"><b>(6)</b></td>
				<td class="align-c"><b>(7)=(5)*(6)</b></td>
			</tr>
			<xsl:for-each select="$tkchinh/KKhaiThueTTDB/NoiDungKhaiThueTTDB">
			<!-- <xsl:number value="position()" format="I"/> -->
			<tr>
				<td class="align-c"><xsl:number format="I"/></td>
				<td class="align-l" colspan="7">
					<xsl:if test="truSoChinh='true' or truSoChinh='1'">
					Trụ sở kinh doanh: <xsl:value-of select="ma_diaDiemKD"/> - <xsl:value-of select="ten_diaDiemKD"/>; 
					<xsl:value-of select="diaChi_diaDiemKD/diaChi"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_xaPhuong"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_tinh"/>
					</xsl:if>
					<xsl:if test="truSoChinh='false' or truSoChinh='0'">
					Địa điểm kinh doanh: <xsl:value-of select="ma_diaDiemKD"/> - <xsl:value-of select="ten_diaDiemKD"/>; 
					<xsl:value-of select="diaChi_diaDiemKD/diaChi"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_xaPhuong"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_tinh"/>
					</xsl:if>
				</td>
			</tr>
	        <xsl:for-each select="doanhThuHangHoaTTDB">
			<xsl:variable name="currentRows1" select="position()"/>
			<tr>
				<td class="align-c"><xsl:value-of select="$currentRows1"/></td>
				<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
				<td class="align-c"><xsl:value-of select="ct3"/></td>
				<td class="align-l"><xsl:value-of select="ct4"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7_soTien)"/></td>
			</tr>
			</xsl:for-each>	 
			</xsl:for-each>
			<tr>
				<td class="align-c"><b/></td>
				<td class="align-l"><b>Tổng cộng</b></td>
				<td class="align-c"><b>[20]</b></td>
				<td class="align-r"/>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/TongCongCT20/tongCT5)"/></td>
				<td class="align-r"/>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/TongCongCT20/tongCT7)"/></td>
			</tr>
			<tr>
				<td class="align-c"><b/></td>
				<td class="align-l"><b>Số thuế được miễn</b></td>
				<td class="align-c"><b>[21]</b></td>
				<td class="align-r"/>
				<td class="align-r"/>
				<td class="align-r"/>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/soThueMienCT21)"/></td>	
			</tr>
			<tr>
				<td class="align-c"><b/></td>
				<td class="align-l"><b>Số thuế còn phải nộp</b></td>
				<td class="align-c"><b>[22]</b></td>
				<td class="align-r"/>
				<td class="align-r"/>
				<td class="align-r"/>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/soThueConPhaiNopCT22)"/></td>	
			</tr>
		</table>	
				
		<div style="padding-top: 15pt">          <b>C. KÊ KHAI THUẾ TÀI NGUYÊN, BẢO VỆ MÔI TRƯỜNG, PHÍ BẢO VỆ MÔI TRƯỜNG</b></div>
		<div style="padding-top: 6pt;padding-bottom: 6pt;text-align: right"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
		<table class="tkhai_table" style="width:100%">
			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Tài nguyên, hàng hóa, sản phẩm</b></td>
				<td class="align-c"><b>Trụ sở kinh doanh/Mã địa điểm kinh doanh</b></td>
				<td class="align-c"><b>Tên địa điểm kinh doanh</b></td>
				<td class="align-c"><b>Mã chỉ tiêu</b></td>
				<td class="align-c"><b>Đơn vị tính</b></td>
				<td class="align-c"><b>Sản lượng/Số lượng</b></td>
				<td class="align-c"><b>Giá tính thuế tài nguyên/mức thuế hoặc phí BVMT</b></td>
				<td class="align-c"><b>Thuế suất/Hệ số K tính phí BVMT</b></td>
				<td class="align-c"><b>Số thuế/phí phải nộp</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>(1)</b></td>
				<td class="align-c"><b>(2)</b></td>
				<td class="align-c"><b>(3)</b></td>
				<td class="align-c"><b>(4)</b></td>
				<td class="align-c"><b>(5)</b></td>
				<td class="align-c"><b>(6)</b></td>
				<td class="align-c"><b>(7)</b></td>
				<td class="align-c"><b>(8)</b></td>
				<td class="align-c"><b>(9)</b></td>
				<td class="align-c"><b>(10)</b></td>
		</tr>
		<tr>
			<td class="align-c"><b>I</b></td>
			<td colspan="9"><b>Khai thuế tài nguyên</b></td>
		</tr>
		<xsl:for-each select="$tkchinh/KKhaiTaiNguyen/ThueTaiNguyen/CTietThueTaiNguyen">
		<xsl:variable name="currentRows" select="position()"/>
		<tr>
			<td class="align-c"><xsl:value-of select="$currentRows"/></td>
			<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
			<td class="align-l"><xsl:value-of select="ct3_ma_diaDiemKD"/></td>
			<td class="align-l"><xsl:value-of select="ct4_ten_diaDiemKD"/></td>
			<td class="align-c"><xsl:value-of select="ct5"/></td>
			<td class="align-l"><xsl:value-of select="ct6"/></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
	        <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
	        <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10_soTien)"/></td>
	    </tr>	
	    </xsl:for-each>	
	     <tr>
			<td class="align-c"/>
			<td colspan="8"><b>Tổng cộng</b></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueTaiNguyen/tongCongCT24)"/></td>
		</tr>
		<tr>
			<td class="align-c"/>
			<td colspan="8"><b>Số thuế được miễn</b></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueTaiNguyen/soThueMienCT25)"/></td>
		</tr>
		<tr>
			<td class="align-c"/>
			<td colspan="8"><b>Số thuế còn phải nộp</b></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueTaiNguyen/soThueConPhaiNopCT26)"/></td>
		</tr>
		<tr>
			<td class="align-c"><b>II</b></td>
			<td colspan="9"><b>Khai thuế bảo vệ môi trường</b></td>
		</tr>
		<xsl:for-each select="$tkchinh/KKhaiTaiNguyen/ThueBVMT/CTietThueBVMT">
		<xsl:variable name="currentRows" select="position()"/>
		<tr>
			<td class="align-c"><xsl:value-of select="$currentRows"/></td>
			<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
			<td class="align-l"><xsl:value-of select="ct3_ma_diaDiemKD"/></td>
			<td class="align-l"><xsl:value-of select="ct4_ten_diaDiemKD"/></td>
			<td class="align-c"><xsl:value-of select="ct5"/></td>
			<td class="align-l"><xsl:value-of select="ct6"/></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
	        <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
	        <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10_soThue)"/></td>
	    </tr>	
	    </xsl:for-each>	
	     <tr>
			<td class="align-c"/>
			<td colspan="8"><b>Tổng cộng</b></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueBVMT/tongCongCT28)"/></td>
		</tr>
		<tr>
			<td class="align-c"/>
			<td colspan="8"><b>Số thuế được miễn</b></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueBVMT/soThueMienCT29)"/></td>
		</tr>
		<tr>
			<td class="align-c"/>
			<td colspan="8"><b>Số thuế còn phải nộp</b></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueBVMT/soThueConPhaiNopCT30)"/></td>
		</tr>
		<tr>
			<td class="align-c"><b>III</b></td>
			<td colspan="9"><b>Khai phí bảo vệ môi trường đối với khai thác khoáng sản</b></td>
		</tr>
		<xsl:for-each select="$tkchinh/KKhaiTaiNguyen/PhiBVMT/CTietPhiBVMT">
		<xsl:variable name="currentRows" select="position()"/>
		<tr>
			<td class="align-c"><xsl:value-of select="$currentRows"/></td>
			<td class="align-l"><xsl:value-of select="ct2_ten"/></td>
			<td class="align-l"><xsl:value-of select="ct3_ma_diaDiemKD"/></td>
			<td class="align-l"><xsl:value-of select="ct4_ten_diaDiemKD"/></td>
			<td class="align-c"><xsl:value-of select="ct5"/></td>
			<td class="align-l"><xsl:value-of select="ct6"/></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
	        <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
	        <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10_soThue)"/></td>
	    </tr>	
	    </xsl:for-each>	
	     <tr>
			<td class="align-c"/>
			<td colspan="8"><b>Tổng cộng</b></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/PhiBVMT/tongCongCT32)"/></td>
		</tr>
		<tr>
			<td class="align-c"/>
			<td colspan="8"><b>Số thuế được miễn</b></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/PhiBVMT/soThueMienCT33)"/></td>
		</tr>
		<tr>
			<td class="align-c"/>
			<td colspan="8"><b>Số thuế còn phải nộp</b></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/PhiBVMT/soThueConPhaiNopCT34)"/></td>
		</tr>
	    </table>	
		
		<div style="padding-top: 15pt">          <b>D. HỖ TRỢ TỰ ĐỘNG THÔNG TIN NỘP THUẾ</b></div>
		<div style="padding-top: 6pt;padding-bottom: 6pt;text-align: right"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
		<table class="tkhai_table" style="width:100%">
			<tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Mã địa điểm kinh doanh</b></td>
				<td class="align-c"><b>Nội dung các khoản nộp NSNN</b></td>
				<td class="align-c"><b>Số tiền</b></td>
				<td class="align-c"><b>Chương</b></td>
				<td class="align-c"><b>Tiểu mục</b></td>
				<td class="align-c"><b>Địa bàn hành chính</b></td>
				<td class="align-c"><b>Cơ quan thu</b></td>
				<td class="align-c"><b>Cơ quan thuế</b></td>
				<td class="align-c"><b>Hạn nộp thuế</b></td>
			</tr>
			<tr>
				<td class="align-c"><b>[35]</b></td>
				<td class="align-c"><b>[36]</b></td>
				<td class="align-c"><b>[37]</b></td>
				<td class="align-c"><b>[38]</b></td>
				<td class="align-c"><b>[39]</b></td>
				<td class="align-c"><b>[40]</b></td>
				<td class="align-c"><b>[41]</b></td>
				<td class="align-c"><b>[42]</b></td>
				<td class="align-c"><b>[43]</b></td>
				<td class="align-c"><b>[44]</b></td>
		</tr>
		<xsl:for-each select="$tkchinh/HoTroThongTinNopThue/ChiTietThongTinNopTHue">
		<xsl:variable name="currentRows" select="position()"/>
		<tr>
			<td class="align-c"><xsl:value-of select="$currentRows"/></td>
			<td class="align-c"><xsl:value-of select="ct36_ma"/></td>
			<td class="align-l"><xsl:value-of select="ct37"/></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct38)"/></td>
			<td class="align-c"><xsl:value-of select="ct39_ma"/></td>
			<td class="align-c"><xsl:value-of select="ct40_ma"/></td>
			<td class="align-c"><xsl:value-of select="ct41_maDBHC"/> - <xsl:value-of select="ct41_tenDBHC"/></td>
			<td class="align-l"><xsl:value-of select="ct42_maCQThu"/> - <xsl:value-of select="ct42_tenCQThu"/></td>
			<td class="align-l"><xsl:value-of select="ct43_maCQThue"/> - <xsl:value-of select="ct43_tenCQThue"/></td>
			<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct44,'dd/mm/yyyy')"/></td>
	    </tr>	
	    </xsl:for-each>	
	     <tr>
			<td colspan="3"><b>Tổng cộng</b></td>
			<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/HoTroThongTinNopThue/tongTienCT44)"/></td>
			<td class="align-r"/>
			<td class="align-r"/>
			<td class="align-r"/>
			<td class="align-r"/>
			<td class="align-r"/>
			<td class="align-r"/>
		</tr>
		</table>

		<div style="padding-top: 6pt">          <b><i><u>Bạn còn được tiếp tục trừ <xsl:value-of select="ihtkk:formatNumber($tkchinh/soTienTruKyTiep)"/> 
		đồng vào doanh thu tính thuế TNCN của kỳ tiếp theo</u></i></b></div>

		<div style="padding-top: 6pt">          Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.</div>
		<br/>
		<xsl:call-template name="tkhaiFooter_01_CNKD"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		
	</xsl:template>	

</xsl:stylesheet>