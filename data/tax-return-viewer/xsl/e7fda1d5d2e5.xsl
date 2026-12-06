<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_TKN_CNKD_TT89">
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
								<span class="mtatentkhai" style="font-size:9pt">
									<xsl:if test="$kyKKhai != '1/2026'">
										<xsl:value-of select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 06 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
									</xsl:if>
									<xsl:if test="$kyKKhai = '1/2026'">
										<xsl:value-of select="'(Kèm theo Thông tư số 50/2026/TT-BTC ngày 13 tháng 5 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
									</xsl:if>
								</span>
							</div>
						</div>
					</td>
				</tr>
			</table>
			<div style="width:100%;padding-top: 10pt;text-align:center">
			<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
			<br/>────────────<br/></div>
			
			<div style="width:100%;padding-top: 10pt;text-align:center"><b>THÔNG BÁO DOANH THU/TỜ KHAI THUẾ NĂM</b><br/>
			<i>(Áp dụng đối với hộ kinh doanh, cá nhân kinh doanh có doanh thu năm từ 01 tỷ đồng trở xuống; hộ kinh doanh, cá nhân kinh doanh nộp thuế TNCN theo phương pháp thuế suất nhân với doanh thu tính thuế đề nghị hoàn thuế; cá nhân hợp tác kinh doanh với tổ chức; cá nhân làm đại lý bán đúng giá đối với hoạt động bảo hiểm, xổ số, bán hàng đa cấp; cá nhân thực hiện hoạt động môi giới thuộc trường hợp phải nộp thuế mà chưa được tổ chức khấu trừ thuế, khai thuế thay, nộp thuế thay trong năm)</i>
			</div>
			
			<div>
				<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;"> 
                       <xsl:if test="$tkchinh/Header/hkd_DTduoi1ty='true' or $tkchinh/Header/hkd_DTduoi1ty='1'">
						
							<input type="checkbox" id="hkd_DTduoi1ty" value="" class="cbt-ct12" checked="checked" disabled="disabled"/>
								</xsl:if>
								<xsl:if test="$tkchinh/Header/hkd_DTduoi1ty='false'or $tkchinh/Header/hkd_DTduoi1ty='0' ">
													<input type="checkbox" id="/hkd_DTduoi1ty" value="" class="cbt-ct12" disabled="disabled"/>
												</xsl:if>
							<label> Hộ kinh doanh, cá nhân kinh doanh có doanh thu năm từ 01 tỷ đồng trở xuống
							</label>  	
				</div>
				<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;"> 
                       <xsl:if test="$tkchinh/Header/hkd_moi_DTduoi1ty='true' or $tkchinh/Header/hkd_moi_DTduoi1ty='1'">
						
							<input type="checkbox" id="hkd_moi_DTduoi1ty" value="" class="cbt-ct12" checked="checked" disabled="disabled"/>
								</xsl:if>
								<xsl:if test="$tkchinh/Header/hkd_moi_DTduoi1ty='false'or $tkchinh/Header/hkd_moi_DTduoi1ty='0' ">
													<input type="checkbox" id="hkd_moi_DTduoi1ty" value="" class="cbt-ct12" disabled="disabled"/>
												</xsl:if>
							<label> Hộ kinh doanh, cá nhân kinh doanh mới ra kinh doanh có doanh thu năm từ 01 tỷ đồng trở xuống
							</label>  	
				</div>
				<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;"> 
                       <xsl:if test="$tkchinh/Header/hkd_PP_ThueSuat='true' or $tkchinh/Header/hkd_PP_ThueSuat='1'">
						
							<input type="checkbox" id="hkd_PP_ThueSuat" value="" class="cbt-ct12" checked="checked" disabled="disabled"/>
								</xsl:if>
								<xsl:if test="$tkchinh/Header/hkd_PP_ThueSuat='false'or $tkchinh/Header/hkd_PP_ThueSuat='0' ">
													<input type="checkbox" id="hkd_PP_ThueSuat" value="" class="cbt-ct12" disabled="disabled"/>
												</xsl:if>
							<label> Hộ kinh doanh, cá nhân kinh doanh nộp thuế TNCN theo phương pháp thuế suất nhân với doanh thu tính thuế đề nghị hoàn thuế
							</label>  	
				</div>
			<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;"> 
                       <xsl:if test="$tkchinh/Header/canhan_XSBHDC='true' or $tkchinh/Header/canhan_XSBHDC='1'">
						
							<input type="checkbox" id="canhan_XSBHDC" value="" class="cbt-ct12" checked="checked" disabled="disabled"/>
								</xsl:if>
								<xsl:if test="$tkchinh/Header/canhan_XSBHDC='false'or $tkchinh/Header/canhan_XSBHDC='0' ">
													<input type="checkbox" id="canhan_XSBHDC" value="" class="cbt-ct12" disabled="disabled"/>
												</xsl:if>
							<label> Cá nhân hợp tác kinh doanh với tổ chức; cá nhân làm đại lý bán đúng giá đối với hoạt động bảo hiểm, xổ số, bán hàng đa cấp; cá nhân thực hiện hoạt động môi giới thuộc trường hợp phải nộp thuế mà chưa được tổ chức khấu trừ thuế, khai thuế thay, nộp thuế thay trong năm
							</label>  	
				</div>
				<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;"> 
                       <xsl:if test="$tkchinh/Header/dieuChinhBoSung='true' or $tkchinh/Header/dieuChinhBoSung='1'">
						
							<input type="checkbox" id="dieuChinhBoSung" value="" class="cbt-ct12" checked="checked" disabled="disabled"/>
								</xsl:if>
								<xsl:if test="$tkchinh/Header/dieuChinhBoSung='false'or $tkchinh/Header/dieuChinhBoSung='0' ">
													<input type="checkbox" id="dieuChinhBoSung" value="" class="cbt-ct12" disabled="disabled"/>
												</xsl:if>
							<label> Cho phép điều chỉnh, bổ sung các tờ khai Mẫu số 01/CNKD đã kê khai theo Thông tư số 40/2021/TT-BTC, Thông tư số 18/2026/TT-BTC; tờ khai Mẫu số 02/CNKD-TMĐT đã kê khai theo Nghị định số 117/2025/NĐ-CP
							</label>  	
				</div>
				<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;"> 
                       <xsl:if test="$tkchinh/Header/giamThue='true' or $tkchinh/Header/giamThue='1'">
						
							<input type="checkbox" id="giamThue" value="" class="cbt-ct12" checked="checked" disabled="disabled"/>
								</xsl:if>
								<xsl:if test="$tkchinh/Header/giamThue='false'or $tkchinh/Header/giamThue='0' ">
													<input type="checkbox" id="giamThue" value="" class="cbt-ct12" disabled="disabled"/>
												</xsl:if>
							<label> Giảm thuế do thiên tai, dịch bệnh, hỏa hoạn, tai nạn và bệnh hiểm nghèo
							</label>  	
				</div>
			</div>
			
			<div style="padding-top: 6pt">
				<table width="95%">
					<tr>
				    <td class="align-r">
					<b>[01]</b> Kỳ tính thuế:
					<xsl:if test="$kieuKy='Y'"> [01a] <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
						
					</xsl:if>
					<xsl:if test="$kieuKy='N'">
						<xsl:if test="substring($kyKKhai,1,1) = '1'">
							[01b] 6 tháng đầu năm <xsl:value-of select="substring($kyKKhai,3,4)"/> (Từ tháng <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuThang"/> đến tháng <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenThang"/>)
						</xsl:if>	
						<xsl:if test="substring($kyKKhai,1,1) = '2'">
							[01c] 6 tháng cuối năm <xsl:value-of select="substring($kyKKhai,3,4)"/> (Từ tháng <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuThang"/> đến tháng <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenThang"/>)
						</xsl:if>
					</xsl:if>
					
				    </td>	
			        </tr>	

					<tr>
						<td class="align-c">          <b>[02] </b>Lần đầu: 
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
						<td>          <b>[06] Tổ chức/cá nhân kê khai, nộp thuế thay theo ủy quyền (nếu có): </b> <xsl:value-of select="$tkchinh/Header/ToChucCNNopThueThay/ct6_ten"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[06.1]</b> Mã số thuế:  <xsl:value-of select="$tkchinh/Header/ToChucCNNopThueThay/ct6_1_ma"/></td>
					</tr>
					<tr/>
					<tr>
						<td>          <b>[06.2]</b> Văn bản ủy quyền (nếu có): Số <xsl:value-of select="$tkchinh/Header/ToChucCNNopThueThay/ct6_2_so"/> 
						ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ToChucCNNopThueThay/ct6_2_ngay,'dd')"/> 
						tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ToChucCNNopThueThay/ct6_2_ngay,'mm')"/> 
						năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ToChucCNNopThueThay/ct6_2_ngay,'yyyy')"/></td>
					</tr>
					<tr/>
					<xsl:if test="not($ttkthue/DLyThue)">
						<tr>
							<td>          <b>[07] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có):</b></td>
						</tr>
						<tr/>
						<tr>
							<td>          <b>[07.1]</b> Mã số thuế:</td>
						</tr>
						<tr>
							<td>          <b>[07.2]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số ..................... ngày..........................</td>
						</tr>
					</xsl:if>
					<xsl:if test="$ttkthue/DLyThue">
						<tr>
							<td>          <b>[07] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b> <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
							</td>
						</tr>
						<tr/>
						<tr>
							<td>          <b>[07.1]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td>
						</tr>
						<tr>
							<td>          <b>[07.2]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số ..................... ngày..........................</td>
						</tr>
					</xsl:if>
				</table>
			</div>
		</div>			
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_TKN_CNKD_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<div class="footer_div">
	<table style="width:100%">
			<tr>
				<td width="35%">
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td width="65%" class="align-c">
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td>
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
				<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Xác nhận điện tử/Ký điện tử)</i>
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
					- Đối với trường hợp hộ kinh doanh, cá nhân kinh doanh có doanh thu năm từ 01 tỷ đồng trở xuống thì chỉ thực hiện thông báo doanh thu; không thực hiện khai số thuế GTGT, thuế TNCN phải nộp.
					<br/>
					- Chỉ tiêu (1) Nhóm ngành nghề tại mục A khai như sau: (1) Phân phối, cung cấp hàng hóa, (2) Dịch vụ, xây dựng không bao thầu  nguyên vật liệu, (3) Hoạt động cho thuê tài sản trừ bất động sản, (4) Sản xuất, vận tải, dịch vụ có gắn với hàng hóa, xây dựng có bao thầu nguyên vật liệu, (5) Hoạt động cung cấp sản phẩm nội dung thông tin số về giải trí, trò chơi điện tử, phim số, ảnh số, nhạc số, quảng cáo số, (6) Hoạt động kinh doanh khác. Trường hợp cá nhân có nhiều ngành nghề thì kê khai mỗi ngành nghề trên 01 dòng.
					<br/>
					- Chỉ tiêu [3.1], [3.2]…tại khoản III, mục C: bao gồm khoáng sản và đất đá bóc, đất đá thải (nếu có).
					<br/>
					- Hệ số K tính phí bảo vệ môi trường đối với khai thác khoáng sản thực hiện theo quy định tại Nghị định số 27/2023/NĐ-CP và các văn bản sửa đổi bổ sung (nếu có)
					<br/>
						
				</tr>
	
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 06 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_01_TKN_CNKD_TT89">
            
        </xsl:call-template>

		<div>     <b>A. XÁC ĐỊNH NGHĨA VỤ THUẾ GTGT, TNCN</b> </div>	<br/>
        <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
        <table class="tkhai_table" style="width:100%">
            <tr>
                <td class="align-c" rowspan="3">
                    <b>STT</b>
                </td>
                <td class="align-c" rowspan="3">
                    <b>Chỉ tiêu</b>
                </td>
                <td class="align-c" rowspan="3">
                    <b>Mã Chỉ tiêu</b>
                </td>
				<td class="align-c" rowspan="2">
                    <b>Nhóm ngành nghề (chỉ áp dụng với mục 1, 2, 5)</b>
                </td>
                <td class="align-c" colspan="4">
                    <b>Thuế GTGT</b>
                </td>
                <td class="align-c" colspan="3">
                    <b>Thuế TNCN</b>
                </td>
				<td class="align-c" colspan="2">
                    <b>Số tiền người nộp thuế trực tiếp nộp vào NSNN</b>
                </td>
				<td class="align-c" colspan="2">
                    <b>Số tiền do tổ chức khấu trừ, nộp thay</b>
                </td>
				<td class="align-c" colspan="2">
                    <b>Số thuế phải nộp thêm</b>
                </td>
				<td class="align-c" colspan="2">
                    <b>Số thuế nộp thừa</b>
                </td>
            </tr>
            <tr>
                <td class="align-c">
                    <b>Tổng doanh thu</b>
                </td>
                <td class="align-c">
                    <b>Trong đó: doanh thu không chịu thuế GTGT</b>
                </td>
                <td class="align-c">
                    <b>Trong đó: doanh thu chịu thuế suất 0%</b>
                </td>
                <td class="align-c">
                    <b>Số thuế phải nộp</b>
                </td>
                <td class="align-c">
                    <b>Doanh thu chịu thuế</b>
                </td>
                <td class="align-c">
                    <b>Doanh thu được trừ để xác định doanh thu tính thuế</b>
                </td>
                <td class="align-c">
                    <b>Số thuế phải nộp</b>
                </td>
				<td class="align-c">
                    <b>GTGT</b>
                </td>
				<td class="align-c">
                    <b>TNCN</b>
                </td>
				<td class="align-c">
                    <b>GTGT</b>
                </td>
				<td class="align-c">
                    <b>TNCN</b>
                </td>
				<td class="align-c">
                    <b>GTGT</b>
                </td>
				<td class="align-c">
                    <b>TNCN</b>
                </td>
				<td class="align-c">
                    <b>GTGT</b>
                </td>
				<td class="align-c">
                    <b>TNCN</b>
                </td>
            </tr>
            <tr>
                <td class="align-c">
                    <b>(1)</b>
                </td>
                <td class="align-c">
                    <b>(2)</b>
                </td>
                <td class="align-c">
                    <b>(3)</b>
                </td>
                <td class="align-c">
                    <b>(4)</b>
                </td>
                <td class="align-c">
                    <b>(5)</b>
                </td>
				<td class="align-c">
                    <b>(6)</b>
                </td>
                <td class="align-c">
                    <b>(7)</b>
                </td>
                <td class="align-c">
                    <b>(8)</b>
                </td>
				<td class="align-c">
                    <b>(9)</b>
                </td>
				<td class="align-c">
                    <b>(10)</b>
                </td>
				<td class="align-c">
                    <b>(11)</b>
                </td>
				<td class="align-c">
                    <b>(12)</b>
                </td>
				<td class="align-c">
                    <b>(13)</b>
                </td>
				<td class="align-c">
                    <b>(14)</b>
                </td>
				<td class="align-c">
                    <b>(15)</b>
                </td>
				<td class="align-c">
                    <b>(16)</b>
                </td>
            </tr>
			<tr>
				<td class="align-c">
                    <b>I</b>
                </td>
                <td class="align-l" colspan="18">
                    <b>Hoạt động sản xuất, kinh doanh hàng hóa, cung cấp dịch vụ (trừ hoạt động cho thuê bất động sản)</b>
                </td>
			</tr>
            <tr>
                <td class="align-c">
                    <b>1</b>
                </td>
                <td class="align-l">
                    <b>Hoạt động sản xuất, kinh doanh hàng hóa, cung cấp dịch vụ có địa điểm kinh doanh cố định</b>
                </td>
				<td class="align-c">
                    <b>[08]</b>
                </td>
				<td class="align-c"/>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_2)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_3)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_4)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_5_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_6)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_7)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_8_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_9_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_10_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_11_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_12_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_13_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_14_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_15_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/tong_ct08_16_soThue)"/></b>
                </td>
            </tr>
            <xsl:for-each select="$tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhDiaDiemCoDinh/CTietDoanhThu">
                <xsl:variable name="currentRows" select="position()"/>
                    <tr> 
					<td class="align-c">1.<xsl:value-of select="$currentRows"/></td>
                        <td/>
                        <td class="align-c">
                            <xsl:value-of select="ct08_ma"/>
                        </td>
						<td class="align-l">
                            <xsl:value-of select="ct08_1_ten"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_2)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_3)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_4)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_5_soThue)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_6)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_7)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_8_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_9_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_10_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_11_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_12_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_13_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_14_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_15_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct08_16_soThue)"/>
                        </td>
                    </tr>
                </xsl:for-each>
            <tr>
                <td class="align-c">
                    <b>2</b>
                </td>
                <td class="align-l">
                    <b>Hoạt động kinh doanh trên nền tảng thương mại điện tử, nền tảng số khác 
                    </b>
                </td>
				<td class="align-c">
                    <b>[09]</b>
                </td>
				<td/>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_2)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_3)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_4)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_5_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_6)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_7)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_8_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_9_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_10_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_11_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_12_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_13_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_14_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_15_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/tong_ct09_16_soThue)"/></b>
                </td>
            </tr>
            <xsl:for-each select="$tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/KinhDoanhTMDT/CTietDoanhThu">
                
				<xsl:variable name="currentRows" select="position()"/>
				
                    <tr> 
					<td class="align-c">2.<xsl:value-of select="$currentRows"/></td>
                        <td/>
                        <td class="align-c">
                            <xsl:value-of select="ct09_ma"/>
                        </td>
						<td class="align-l">
                            <xsl:value-of select="ct09_1_ten"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_2)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_3)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_4)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_5_soThue)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_6)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_7)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_8_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_9_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_10_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_11_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_12_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_13_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_14_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_15_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct09_16_soThue)"/>
                        </td>
                    </tr>
                </xsl:for-each>
           
            <tr>
                <td class="align-c">
                    <b>3</b>
                </td>
                <td class="align-l">
                    <b>Hoạt động đại lý xổ số, bảo hiểm, bán hàng đa cấp</b>
                </td>
				<td class="align-c">
                    <b>[10]</b>
                </td>
				<td/>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_2)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_3)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_4)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_5_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_6)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_7)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_8_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_9_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_10_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_11_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_12_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_13_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_14_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_15_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongXSBHDC/CTietDoanhThu/ct10_16_soThue)"/></b>
                </td>
            </tr>
            
			<tr>
                <td class="align-c">
                    <b>4</b>
                </td>
                <td class="align-l">
                    <b>Hoạt động môi giới</b>
                </td>
				<td class="align-c">
                    <b>[11]</b>
                </td>
				<td/>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_2)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_3)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_4)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_5_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_6)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_7)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_8_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_9_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_10_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_11_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_12_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_13_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_14_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_15_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongMoiGioi/CTietDoanhThu/ct11_16_soThue)"/></b>
                </td>
            </tr>
            
			<tr>
                <td class="align-c">
                    <b>5</b>
                </td>
                <td class="align-l">
                    <b>Hoạt động cá nhân hợp tác kinh doanh với tổ chức 
                    </b>
                </td>
				<td class="align-c">
                    <b>[12]</b>
                </td>
				<td/>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_2)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_3)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_4)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_5_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_6)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_7)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_8_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_9_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_10_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_11_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_12_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_13_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_14_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_15_soThue)"/></b>
                </td>
				<td class="align-r"> <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/tong_ct12_16_soThue)"/></b>
                </td>
            </tr>
            <xsl:for-each select="$tkchinh/KhaiThueGTGTTNCN/Muc_I/ChiTietMucI/HoatDongHopTacKD/CTietDoanhThu">
                <xsl:variable name="currentRows" select="position()"/>
                    <tr> 
					<td class="align-c">5.<xsl:value-of select="$currentRows"/></td>
                        <td/>
                        <td class="align-c">
                            <xsl:value-of select="ct12_ma"/>
                        </td>
						<td class="align-l">
                            <xsl:value-of select="ct12_1_ten"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_2)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_3)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_4)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_5_soThue)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_6)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_7)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_8_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_9_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_10_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_11_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_12_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_13_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_14_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_15_soThue)"/>
                        </td>
						<td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct12_16_soThue)"/>
                        </td>
                    </tr>
                </xsl:for-each>
			
            <tr>
                <td class="align-c">
                    <b>6</b>
                </td>
                <td class="align-l">
                    <b>Tổng cộng</b>
                </td>
                <td class="align-c">
                    <b>[13]</b>
                </td>
				<td/>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_1)"/></b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_2)"/></b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_3)"/></b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_4)"/></b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_5)"/></b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_6)"/></b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_7)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_8)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_9)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_10)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_11)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_12)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_13)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_14)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/TongCongCT13/ct_13_15)"/></b>
                </td>
            </tr>
			<tr>
                <td class="align-c">
                    <b>7</b>
                </td>
                <td class="align-l" colspan="8">
                    <b>Số thuế TNCN từ hoạt động sản xuất, kinh doanh (trừ hoạt động cho thuê bất động sản) được giảm do thiên tai, dịch bệnh, hỏa hoạn, tai nạn và bệnh hiểm nghèo theo Quyết định giảm thuế của cơ quan thuế     [14]</b>
                </td>
                <td class="align-c" colspan="10">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/SoThueTNCNGiamCT14)"/></b>
                </td>
            </tr>
			<tr>
                <td class="align-c">
                    <b>8</b>
                </td>
                <td class="align-l" colspan="8">
                    <b>Số thuế TNCN còn phải nộp     [15]</b>
                </td>
                <td class="align-c" colspan="10">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/SoThueTNCNConPhaiNopCT15)"/></b>
                </td>
            </tr>
            <tr>
                <td class="align-c">
                    <b>9</b>
                </td>
                <td class="align-l" colspan="8">
                    <b>Số thuế TNCN được miễn từ 50.000 đồng trở xuống     [16]</b>
                </td>
                <td class="align-c" colspan="10">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/SoThueTNCNMienCT16)"/></b>
                </td>
            </tr>
			<tr>
                <td class="align-c">
                    <b>10</b>
                </td>
                <td class="align-l" colspan="8">
                    <b>Số thuế TNCN còn phải nộp sau miễn số thuế từ 50.000 đồng trở xuống     [17]</b>
                </td>
                <td class="align-c" colspan="10">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/SoThueTNCNCPNMienCT17)"/></b>
                </td>
            </tr>
			<tr>
                <td class="align-c">
                    <b>11</b>
                </td>
                <td class="align-l" colspan="8">
                    <b>Số thuế TNCN nộp thừa     [18]</b>
                </td>
                <td class="align-c" colspan="10">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_I/SoThueTNCNThuaCT18)"/></b>
                </td>
            </tr>
			<tr>
                <td class="align-c">
                    <b>II</b>
                </td>
                <td class="align-l">
                    <b>Hoạt động cho thuê bất động sản</b>
                </td>
				<td class="align-c">
                    <b>[19]</b>
                </td>
				<td/>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_2)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_3)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_4)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_5_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_6)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_7)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_8_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_9_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_10_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_11_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_12_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_13_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_14_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_15_soThue)"/></b>
                </td>
				<td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/ChiTietMucII/HoatDongBDS/CTietDoanhThu/ct19_16_soThue)"/></b>
                </td>
            </tr>
			<tr>
                <td class="align-c">
                    <b>1</b>
                </td>
                <td class="align-l" colspan="8">
                    <b>Số thuế TNCN từ hoạt động cho thuê bất động sản được giảm do thiên tai, dịch bệnh, hỏa hoạn, tai nạn và bệnh hiểm nghèo theo Quyết định giảm thuế của cơ quan thuế [20]</b>
                </td>
                <td class="align-c" colspan="10">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/SoThueTNCNGiamCT20)"/></b>
                </td>
            </tr>
			<tr>
                <td class="align-c">
                    <b>2</b>
                </td>
                <td class="align-l" colspan="8">
                    <b>Số thuế TNCN nộp thừa     [21]</b>
                </td>
                <td class="align-c" colspan="10">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueGTGTTNCN/Muc_II/SoThueTNCNThuaCT21)"/></b>
                </td>
            </tr>
        </table>

        <div style="padding-top: 15pt">          <b>B. KÊ KHAI THUẾ
            TIÊU THỤ ĐẶC BIỆT
        </b>
        </div>
        <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
		
       <table class="tkhai_table" style="width:100%">
            <tr>
                <td class="align-c">
                    <b>STT</b>
                </td>
                <td class="align-c">
                    <b>Hàng hóa, dịch vụ chịu thuế TTĐB</b>
                </td>
                <td class="align-c">
                    <b>Mã chỉ tiêu</b>
                </td>
                <td class="align-c">
                    <b>Đơn vị tính</b>
                </td>
                <td class="align-c">
                    <b>Doanh thu tính thuế TTĐB</b>
                </td>
                <td class="align-c">
                    <b>Thuế suất</b>
                </td>
                <td class="align-c">
                    <b>Số thuế phải nộp</b>
                </td>
            </tr>
            <tr>
                <td class="align-c">
                    <b>(1)</b>
                </td>
                <td class="align-c">
                    <b>(2)</b>
                </td>
                <td class="align-c">
                    <b>(3)</b>
                </td>
                <td class="align-c">
                    <b>(4)</b>
                </td>
                <td class="align-c">
                    <b>(5)</b>
                </td>
                <td class="align-c">
                    <b>(6)</b>
                </td>
                <td class="align-c">
                    <b>(7)=(5)*(6)</b>
                </td>
            </tr>
            <xsl:for-each select="$tkchinh/KKhaiThueTTDB/NoiDungKhaiThueTTDB">
                <tr>
                    <td class="align-c">
                        <xsl:number format="I"/>
                    </td>
                    <td class="align-l" colspan="7">
                        <xsl:if test="truSoChinh='true' or truSoChinh='1'">
                            Trụ sở kinh doanh:
                            <xsl:value-of select="ma_diaDiemKD"/> - <xsl:value-of select="ten_diaDiemKD"/>;
                            <xsl:value-of select="diaChi_diaDiemKD/diaChi"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_xaPhuong"/>,
                            <xsl:value-of select="diaChi_diaDiemKD/ten_tinh"/>
                        </xsl:if>
                        <xsl:if test="truSoChinh='false' or truSoChinh='0'">
                            Địa điểm kinh doanh:
                            <xsl:value-of select="ma_diaDiemKD"/> - <xsl:value-of select="ten_diaDiemKD"/>;
                            <xsl:value-of select="diaChi_diaDiemKD/diaChi"/>, <xsl:value-of select="diaChi_diaDiemKD/ten_xaPhuong"/>,
                            <xsl:value-of select="diaChi_diaDiemKD/ten_tinh"/>
                        </xsl:if>
                    </td>
                </tr>
                <xsl:for-each select="doanhThuHangHoaTTDB">
                    <xsl:variable name="currentRows1" select="position()"/>
                    <tr>
                        <td class="align-c">
                            <xsl:value-of select="$currentRows1"/>
                        </td>
                        <td class="align-l">
                            <xsl:value-of select="ct2_ten"/>
                        </td>
                        <td class="align-c">
                            <xsl:value-of select="ct3"/>
                        </td>
                        <td class="align-l">
                            <xsl:value-of select="ct4"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct5)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct6)"/>
                        </td>
                        <td class="align-r">
                            <xsl:value-of select="ihtkk:formatNumber(ct7_soTien)"/>
                        </td>
                    </tr>
                </xsl:for-each>
            </xsl:for-each>
            <tr>
                <td class="align-c">
                    <b/>
                </td>
                <td class="align-l">
                    <b>Tổng cộng</b>
                </td>
                <td class="align-c">
                    <b>[23]</b>
                </td>
                <td class="align-r"/>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/TongCongCT23/tongCT23_1)"/></b>
                </td>
                <td class="align-r"/>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/TongCongCT23/tongCT23_2)"/></b>
                </td>
            </tr>
            <tr>
                <td class="align-c">
                    <b/>
                </td>
                <td class="align-l">
                    <b>Số thuế được miễn từ 50.000 đồng trở xuống</b>
                </td>
                <td class="align-c">
                    <b>[24]</b>
                </td>
                <td class="align-r" colspan="4">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/soThueMienCT24)"/></b>
                </td>
            </tr>
            <tr>
                <td class="align-c">
                    <b/>
                </td>
                <td class="align-l">
                    <b>Số thuế còn phải nộp</b>
                </td>
                <td class="align-c">
                    <b>[25]</b>
                </td>
                <td class="align-r" colspan="4">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiThueTTDB/soThueConPhaiNopCT25)"/></b>
                </td>
            </tr>
        </table>

        <div style="padding-top: 15pt">          <b>C. KÊ KHAI THUẾ
            TÀI NGUYÊN, BẢO VỆ MÔI TRƯỜNG, PHÍ BẢO VỆ MÔI TRƯỜNG
        </b>
        </div>
        <div style="padding-top: 6pt;padding-bottom: 6pt;text-align: right">
            <i>Đơn vị tiền: Đồng Việt Nam</i>
        </div>
        <table class="tkhai_table" style="width:100%">
            <tr>
                <td class="align-c">
                    <b>STT</b>
                </td>
                <td class="align-c">
                    <b>Tài nguyên, hàng hóa, sản phẩm</b>
                </td>
                <td class="align-c">
                    <b>Trụ sở kinh doanh/Mã địa điểm kinh doanh</b>
                </td>
                <td class="align-c">
                    <b>Tên địa điểm kinh doanh</b>
                </td>
                <td class="align-c">
                    <b>Mã chỉ tiêu</b>
                </td>
                <td class="align-c">
                    <b>Đơn vị tính</b>
                </td>
                <td class="align-c">
                    <b>Sản lượng/Số lượng</b>
                </td>
                <td class="align-c">
                    <b>Giá tính thuế tài nguyên/mức thuế hoặc phí BVMT</b>
                </td>
                <td class="align-c">
                    <b>Thuế suất/Hệ số K tính phí BVMT</b>
                </td>
                <td class="align-c">
                    <b>Số thuế/phí phải nộp</b>
                </td>
            </tr>
            <tr>
                <td class="align-c">
                    <b>(1)</b>
                </td>
                <td class="align-c">
                    <b>(2)</b>
                </td>
                <td class="align-c">
                    <b>(3)</b>
                </td>
                <td class="align-c">
                    <b>(4)</b>
                </td>
                <td class="align-c">
                    <b>(5)</b>
                </td>
                <td class="align-c">
                    <b>(6)</b>
                </td>
                <td class="align-c">
                    <b>(7)</b>
                </td>
                <td class="align-c">
                    <b>(8)</b>
                </td>
                <td class="align-c">
                    <b>(9)</b>
                </td>
                <td class="align-c">
                    <b>(10)</b>
                </td>
            </tr>
            <tr>
                <td class="align-c">
                    <b>I</b>
                </td>
                <td colspan="9">
                    <b>Khai thuế tài nguyên</b>
                </td>
            </tr>
            <xsl:for-each select="$tkchinh/KKhaiTaiNguyen/ThueTaiNguyen/CTietThueTaiNguyen">
                <xsl:variable name="currentRows" select="position()"/>
                <tr>
                    <td class="align-c">
                        <xsl:value-of select="$currentRows"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct2_ten"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct3_ma_diaDiemKD"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct4_ten_diaDiemKD"/>
                    </td>
                    <td class="align-c">
                        <xsl:value-of select="ct5"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct6"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct7)"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct8)"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct9)"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct10_soTien)"/>
                    </td>
                </tr>
            </xsl:for-each>
            <tr>
                <td class="align-c"/>
                <td colspan="8">
                    <b>Tổng cộng</b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueTaiNguyen/tongCongCT27)"/></b>
                </td>
            </tr>
            <tr>
                <td class="align-c"/>
                <td colspan="8">
                    <b>Số thuế được miễn từ 50.000 đồng trở xuống [28]=[27]&gt;=50.000</b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueTaiNguyen/soThueMienCT28)"/></b>
                </td>
            </tr>
            <tr>
                <td class="align-c"/>
                <td colspan="8">
                    <b>Số thuế còn phải nộp [29]=[27]-[28]</b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueTaiNguyen/soThueConPhaiNopCT29)"/></b>
                </td>
            </tr>
            <tr>
                <td class="align-c">
                    <b>II</b>
                </td>
                <td colspan="9">
                    <b>Khai thuế bảo vệ môi trường</b>
                </td>
            </tr>
            <xsl:for-each select="$tkchinh/KKhaiTaiNguyen/ThueBVMT/CTietThueBVMT">
                <xsl:variable name="currentRows" select="position()"/>
                <tr>
                    <td class="align-c">
                        <xsl:value-of select="$currentRows"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct2_ten"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct3_ma_diaDiemKD"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct4_ten_diaDiemKD"/>
                    </td>
                    <td class="align-c">
                        <xsl:value-of select="ct5"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct6"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct7)"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct8)"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct9)"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct10_soThue)"/>
                    </td>
                </tr>
            </xsl:for-each>
            <tr>
                <td class="align-c"/>
                <td colspan="8">
                    <b>Tổng cộng</b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueBVMT/tongCongCT31)"/></b>
                </td>
            </tr>
            <tr>
                <td class="align-c"/>
                <td colspan="8">
                    <b>Số thuế được miễn từ 50.000 đồng trở xuống [30]=[29]&gt;=50.000</b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueBVMT/soThueMienCT32)"/></b>
                </td>
            </tr>
            <tr>
                <td class="align-c"/>
                <td colspan="8">
                    <b>Số thuế còn phải nộp [33]=[31]-[32]</b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/ThueBVMT/soThueConPhaiNopCT33)"/></b>
                </td>
            </tr>
            <tr>
                <td class="align-c">
                    <b>III</b>
                </td>
                <td colspan="9">
                    <b>Khai phí bảo vệ môi trường đối với khai thác khoáng sản</b>
                </td>
            </tr>
            <xsl:for-each select="$tkchinh/KKhaiTaiNguyen/PhiBVMT/CTietPhiBVMT">
                <xsl:variable name="currentRows" select="position()"/>
                <tr>
                    <td class="align-c">
                        <xsl:value-of select="$currentRows"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct2_ten"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct3_ma_diaDiemKD"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct4_ten_diaDiemKD"/>
                    </td>
                    <td class="align-c">
                        <xsl:value-of select="ct5"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct6"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct7)"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct8)"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct9)"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct10_soThue)"/>
                    </td>
                </tr>
            </xsl:for-each>
            <tr>
                <td class="align-c"/>
                <td colspan="8">
                    <b>Tổng cộng</b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/PhiBVMT/tongCongCT35)"/></b>
                </td>
            </tr>
            <tr>
                <td class="align-c"/>
                <td colspan="8">
                    <b>Số phí được miễn từ 50.000 đồng trở xuống [36]=[35]&gt;=50.000</b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/PhiBVMT/soThueMienCT36)"/></b>
                </td>
            </tr>
            <tr>
                <td class="align-c"/>
                <td colspan="8">
                    <b>Số phí còn phải nộp [37]=[35]-[36]</b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KKhaiTaiNguyen/PhiBVMT/soThueConPhaiNopCT37)"/></b>
                </td>
            </tr>
        </table>

        <div style="padding-top: 15pt">          <b>D. HỖ TRỢ TỰ ĐỘNG
            THÔNG TIN NỘP THUẾ
        </b>
        </div>
        <div style="padding-top: 5pt;padding-bottom: 5pt;text-align: right">
            <i>Đơn vị tiền: Đồng Việt Nam</i>
        </div>
        <table class="tkhai_table" style="width:100%">
            <tr>
                <td class="align-c">
                    <b>STT</b>
                </td>
                <td class="align-c">
                    <b>Mã địa điểm kinh doanh</b>
                </td>
                <td class="align-c">
                    <b>Nội dung các khoản nộp NSNN</b>
                </td>
                <td class="align-c">
                    <b>Số tiền</b>
                </td>
                <td class="align-c">
                    <b>Chương</b>
                </td>
                <td class="align-c">
                    <b>Tiểu mục</b>
                </td>
                <td class="align-c">
                    <b>Địa bàn hành chính</b>
                </td>
                <td class="align-c">
                    <b>Cơ quan thu</b>
                </td>
                <td class="align-c">
                    <b>Cơ quan thuế</b>
                </td>
                <td class="align-c">
                    <b>Hạn nộp thuế</b>
                </td>
            </tr>
            <tr>
                <td class="align-c">
                    <b>[38]</b>
                </td>
                <td class="align-c">
                    <b>[39]</b>
                </td>
                <td class="align-c">
                    <b>[40]</b>
                </td>
                <td class="align-c">
                    <b>[41]</b>
                </td>
                <td class="align-c">
                    <b>[42]</b>
                </td>
                <td class="align-c">
                    <b>[43]</b>
                </td>
                <td class="align-c">
                    <b>[44]</b>
                </td>
                <td class="align-c">
                    <b>[45]</b>
                </td>
                <td class="align-c">
                    <b>[46]</b>
                </td>
                <td class="align-c">
                    <b>[47]</b>
                </td>
            </tr>
            <xsl:for-each select="$tkchinh/HoTroThongTinNopThue/ChiTietThongTinNopTHue">
                <xsl:variable name="currentRows" select="position()"/>
                <tr>
                    <td class="align-c">
                        <xsl:value-of select="$currentRows"/>
                    </td>
                    <td class="align-c">
                        <xsl:value-of select="ct39_ma"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct40"/>
                    </td>
                    <td class="align-r">
                        <xsl:value-of select="ihtkk:formatNumber(ct41)"/>
                    </td>
                    <td class="align-c">
                        <xsl:value-of select="ct42_ma"/>
                    </td>
                    <td class="align-c">
                        <xsl:value-of select="ct43_ma"/>
                    </td>
                    <td class="align-c">
                        <xsl:value-of select="ct44_maDBHC"/> -
                        <xsl:value-of select="ct44_tenDBHC"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct45_maCQThu"/> -
                        <xsl:value-of select="ct45_tenCQThu"/>
                    </td>
                    <td class="align-l">
                        <xsl:value-of select="ct46_maCQThue"/> -
                        <xsl:value-of select="ct46_tenCQThue"/>
                    </td>
                    <td class="align-c">
                        <xsl:value-of select="ihtkk:stringDatetime(ct47,'dd/mm/yyyy')"/>
                    </td>
                </tr>
            </xsl:for-each>
            <tr>
				<td class="align-r"/>
                <td class="align-r"/>
				 <td class="align-c">
                    <b>Tổng cộng</b>
                </td>
                <td class="align-r">
                    <b><xsl:value-of select="ihtkk:formatNumber($tkchinh/HoTroThongTinNopThue/tongTienCT46)"/></b>
                </td>
                <td class="align-r"/>
                <td class="align-r"/>
                <td class="align-r"/>
                <td class="align-r"/>
                <td class="align-r"/>
                <td class="align-r"/>
            </tr>
        </table>
         <div> <b>E. ĐỀ NGHỊ XỬ LÝ KHOẢN NỘP THỪA</b> </div>
					<br/>					
					<table>
						<tr>
							<td class="align-l" colspan="3"><b>[49]</b> Đề nghị hoàn trả:</td>
							
						</tr>
						<tr>
							<td class="align-l" colspan="3"><b>[49.1]</b> Thuế GTGT:     <xsl:value-of select="ihtkk:formatNumber($tkchinh/XuLyNopThua/HoanTra/ct49_1_ThueGTGT)"/> </td>
							
						</tr>
						<tr>
							<td class="align-l" colspan="3"><b>[49.2]</b> Số thuế TNCN từ hoạt động sản xuất kinh doanh (trừ hoạt động cho thuê nhà):     <xsl:value-of select="ihtkk:formatNumber($tkchinh/XuLyNopThua/HoanTra/ct49_2_ThueTNCN)"/> </td>
							
						</tr>
						<tr>
							<td class="align-l" colspan="3"><b>[49.3]</b> Số thuế TNCN từ hoạt động cho thuê nhà:     <xsl:value-of select="ihtkk:formatNumber($tkchinh/XuLyNopThua/HoanTra/ct49_3_ThueTNCN)"/> </td>
							
						</tr>
						<tr>
							<td class="align-l" colspan="3"><b>[49.4]</b> Tổng cộng:      <xsl:value-of select="ihtkk:formatNumber($tkchinh/XuLyNopThua/HoanTra/ct49_4_TongCong)"/> </td>
							
						</tr>
						<tr>
							<td class="align-l" colspan="3"><b>[50]</b> Số bù trừ cho các phát sinh của kỳ sau:</td>	
						</tr>
						<tr>
							<td class="align-l" colspan="3"><b>[50.1]</b> Số thuế GTGT:      <xsl:value-of select="ihtkk:formatNumber($tkchinh/XuLyNopThua/BuTruKySau/ct50_1_ThueGTGT)"/> </td>
							
						</tr>
						<tr>
							<td class="align-l" colspan="3"><b>[50.2]</b> Số thuế TNCN từ hoạt động sản xuất kinh doanh (trừ hoạt động cho thuê nhà):      <xsl:value-of select="ihtkk:formatNumber($tkchinh/XuLyNopThua/BuTruKySau/ct50_2_ThueTNCN)"/> </td>
							
						</tr>
						<tr>
							<td class="align-l" colspan="3"><b>[50.3]</b> Số thuế TNCN từ hoạt động cho thuê nhà:      <xsl:value-of select="ihtkk:formatNumber($tkchinh/XuLyNopThua/BuTruKySau/ct50_3_ThueTNCN)"/> </td>
							
						</tr>
						<tr>
							<td class="align-l" colspan="3"><b>[50.4]</b> Tổng cộng:      <xsl:value-of select="ihtkk:formatNumber($tkchinh/XuLyNopThua/BuTruKySau/ct50_4_TongCong)"/> </td>
							
						</tr>
						<tr>
							<td class="align-l" colspan="3"><b>[51]</b> ☒   Thông tin hoàn trả: </td>
							
						</tr>
						<!-- <tr>
							<td class="align-l" colspan="3">
							<xsl:if test="$tkchinh/XuLyNopThua/HoanTra/HinhThucHoanTra/chuyenKhoan='true'">
							<b>[52]</b>&#x2612; &#160;&#160;Chuyển khoản:   
                        </xsl:if>
						<xsl:if test="$tkchinh/XuLyNopThua/HoanTra/HinhThucHoanTra/chuyenKhoan='1'">
							<b>[52]</b>&#x2612; &#160;&#160;Chuyển khoản:   
                        </xsl:if>
						<xsl:if test="$tkchinh/XuLyNopThua/HoanTra/HinhThucHoanTra/chuyenKhoan='false'">
							<b>[52]</b>&#x2610; &#160;&#160;Chuyển khoản:     
                        </xsl:if>
						<xsl:if test="$tkchinh/XuLyNopThua/HoanTra/HinhThucHoanTra/chuyenKhoan='0'">
							<b>[52]</b>&#x2610; &#160;&#160;Chuyển khoản:     
                        </xsl:if>
							</td>					
												
						</tr> -->
						<tr>
							<td class="align-l" colspan="3"><b>[51.1]</b>Tên chủ tài khoản:     
							<xsl:value-of select="$tkchinh/XuLyNopThua/HoanTra/HinhThucHoanTra/tenChuTaiKhoan"/></td>
							
						</tr>
						<tr>
							<td class="align-l"><b>[51.2]</b>Tài khoản số:     
							<xsl:value-of select="$tkchinh/XuLyNopThua/HoanTra/HinhThucHoanTra/soTaiKhoan"/></td>
							<td class="align-l" colspan="2"><b>[51.3]</b>Tại Ngân hàng/KBNN:     
							<xsl:value-of select="$tkchinh/XuLyNopThua/HoanTra/HinhThucHoanTra/tenNganHang"/></td>	
						</tr>
										
					</table>
					<br/>	
					<div>Thông tin người nộp thuế đề nghị bù trừ khoản nộp thừa với khoản nợ, khoản thu phát sinh hoặc đề nghị hoàn kiêm bù trừ thu ngân sách nhà nước:</div>
					<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
					<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>							
					        <td class="align-c" colspan="10"><b>Thông tin khoản nợ/khoản thu phát sinh</b></td>
							<td class="align-c" rowspan="2"><b>Số tiền còn phải nộp đề nghị bù trừ với số tiền nộp thừa</b></td>
							<td class="align-c" rowspan="2"><b>Số tiền còn phải nộp sau bù trừ</b></td>
				            
				            </tr>
							<tr>
							
							<td class="align-c"><b>Mã số thuế</b></td>
							<td class="align-c"><b>Tên NNT</b></td>
							<td class="align-c"><b>Mã định danh khoản phải nộp (ID)(nếu có)</b></td>
							<td class="align-c"><b>Nội dung khoản nợ/ phát sinh</b></td>
							<td class="align-c"><b>Chương</b></td>
							<td class="align-c"><b>Tiểu mục</b></td>
							<td class="align-c"><b>Tên cơ quan thuế quản lý khoản thu</b></td>
							<td class="align-c"><b>Địa bàn hành chính</b></td>
							<td class="align-c"><b>Hạn nộp</b></td>
							<td class="align-c"><b>Số tiền còn phải nộp</b></td>							
							</tr>          
					<tr>
							<td class="align-c"><b>[52]</b></td>
							<td class="align-c"><b>[53]</b></td>
							<td class="align-c"><b>[54]</b></td>
							<td class="align-c"><b>[55]</b></td>
							<td class="align-c"><b>[56]</b></td>
							<td class="align-c"><b>[57]</b></td>
							<td class="align-c"><b>[58]</b></td>
							<td class="align-c"><b>[59]</b></td>
							<td class="align-c"><b>[60]</b></td>
							<td class="align-c"><b>[61]</b></td>
							<td class="align-c"><b>[62]</b></td>
							<td class="align-c"><b>[63]</b></td>
							<td class="align-c"><b>[64]=[62]-[63]</b></td>
							
						</tr>
					
						<xsl:for-each select="$tkchinh/XuLyNopThua/DeNghiBuTru/BangBuTru/TTinKhoanNoKhoanThuPS">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-c"><xsl:value-of select="ct53"/></td>
								<td class="align-c"><xsl:value-of select="ct54"/></td>
								<td class="align-c"><xsl:value-of select="ct55"/></td>
								<td class="align-c"><xsl:value-of select="ct56"/></td>
								<td class="align-c"><xsl:value-of select="ct57_ma"/></td>
								<td class="align-c"><xsl:value-of select="ct58_ma"/></td>
								<td class="align-c"><xsl:value-of select="ct59_ma"/> - <xsl:value-of select="ct59_ten"/></td>
								<td class="align-c"><xsl:value-of select="ct60_ma_xa"/> - <xsl:value-of select="ct60_ten_xa"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct61,'dd/mm/yyyy')"/> </td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct62)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct63)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct64)"/></td>
	         					
	         				</tr>	
	         		</xsl:for-each>	
	         		
	         		<tr>
						<td class="align-c" colspan="10"><b>Tổng cộng</b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/XuLyNopThua/DeNghiBuTru/BangBuTru/tong_ct62)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/XuLyNopThua/DeNghiBuTru/BangBuTru/tong_ct63)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/XuLyNopThua/DeNghiBuTru/BangBuTru/tong_ct64)"/></b></td>
						
					</tr>
					
				</table>

        <div style="padding-top: 6pt">          Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.
        </div>
        <br/>
        <xsl:call-template name="tkhaiFooter_01_TKN_CNKD_TT89"/>
        <table style="page-break-inside: avoid;">
            <tr>
                <td>
                    <div id="sigDiv"/>
                </td>
            </tr>
        </table>
		
	</xsl:template>

</xsl:stylesheet>