<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/>
<xsl:template name="tkhaiFooter_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/ <br/>Ký điện tử/ Xác nhận điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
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
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>

	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 06 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:call-template name="tkhaiHeader-01PSC">
			<xsl:with-param name="mauTKhai" select="'01/TK-PSC'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="ghuchuTK" select="' '"/>
		</xsl:call-template>
		<div class="ndungtkhai_div">
			<div class="content">
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Mã chỉ tiêu</b></td>
						<td class="align-c"><b>Đơn vị tính</b></td>
						<td class="align-c"><b>Giá trị</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>(1)</b></td>
						<td class="align-c"><b>(2)</b></td>
						<td class="align-c"><b>(3)</b></td>
						<td class="align-c"><b>(4)</b></td>
						<td class="align-c"><b>(5)</b></td>
					</tr>
						<tr>
							<td class="align-c">1</td>
							<td class="align-l">Sản lượng dầu khí xuất bán</td>
							<td class="align-c">[18]</td>
							<td class="align-c"><xsl:choose><xsl:when test="string($tkchinh/CT18/ten_donvitinh) != ''"><xsl:value-of select="$tkchinh/CT18/ten_donvitinh"/></xsl:when><xsl:otherwise>Thùng; MMBTU; GJ</xsl:otherwise></xsl:choose></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT18/giaTri)"/></td>
						</tr>
						<tr>
							<td class="align-c"><i>2</i></td>
							<td class="align-l"><i>Sản lượng dầu thô, condensate, khí thiên nhiên xuất bán quy đổi [18a]=[18]x[18b]</i></td>
							<td class="align-c"><i>[18a]</i></td>
							<td class="align-c"><i><xsl:choose><xsl:when test="string($tkchinh/CT18A/ten_donvitinh) != ''"><xsl:value-of select="$tkchinh/CT18A/ten_donvitinh"/></xsl:when><xsl:otherwise>Tấn; m3</xsl:otherwise></xsl:choose></i></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT18A/giaTri)"/></td>
						</tr>
						<tr>
							<td class="align-c"><i>3</i></td>
							<td class="align-l"><i>Hệ số quy đổi</i></td>
							<td class="align-c"><i>[18b]</i></td>
							<td class="align-c"><i><xsl:choose><xsl:when test="string($tkchinh/CT18B/ten_donvitinh) != ''"><xsl:value-of select="$tkchinh/CT18B/ten_donvitinh"/></xsl:when><xsl:otherwise>Thùng/tấn; MMBTU/m3; GJ/m3</xsl:otherwise></xsl:choose></i></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT18B/giaTri)"/></td>
						</tr>
						<tr>
							<td class="align-c">4</td>
							<td class="align-l">Giá tính thuế</td>
							<td class="align-c">[19]</td>
							<td class="align-c"><xsl:choose><xsl:when test="string($tkchinh/CT19/ten_donvitinh) != ''"><xsl:value-of select="$tkchinh/CT19/ten_donvitinh"/></xsl:when><xsl:otherwise>USD/Thùng; USD/MMBTU; USD/GJ</xsl:otherwise></xsl:choose></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT19/giaTri)"/></td>
						</tr>
						<tr>
							<td class="align-c">5</td>
							<td class="align-l">Doanh thu [20]=[18]x[19]</td>
							<td class="align-c">[20]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct20)"/></td>
						</tr>
						<tr>
							<td class="align-c">6</td>
							<td class="align-l">Tỷ lệ thanh toán bằng USD</td>
							<td class="align-c">[21]</td>
							<td class="align-c">%</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21)"/></td>
						</tr>
						<tr>
							<td class="align-c">7</td>
							<td class="align-l">Tỷ giá khai thuế quy đổi</td>
							<td class="align-c">[22]</td>
							<td class="align-c">VND/USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22)"/></td>
						</tr>
						<tr>
							<td class="align-c"><b>I</b></td>
							<td class="align-l" colspan="4"><b>Xác định nghĩa vụ thuế tài nguyên</b></td>
						</tr>
						<tr>
							<td class="align-c">8</td>
							<td class="align-l">Tỷ lệ thuế tài nguyên tạm tính</td>
							<td class="align-c">[23]</td>
							<td class="align-c">%</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>
						</tr>
						<tr>
							<td class="align-c">9</td>
							<td class="align-l">Số tiền thuế tài nguyên tạm tính phải nộp [24]=[20]x[23]</td>
							<td class="align-c">[24]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
						</tr>
						<tr>
							<td class="align-c">10</td>
							<td class="align-l">Số thuế tài nguyên nộp thừa theo quyết toán kỳ trước chuyển sang (nếu có)</td>
							<td class="align-c">[25]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
						</tr>
						<tr>
							<td class="align-c">11</td>
							<td class="align-l">Số thuế tài nguyên phải nộp sau khi bù trừ với số thuế nộp thừa theo quyết toán kỳ trước [26]=[24]-[25]</td>
							<td class="align-c">[26]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
						</tr>
						<tr>
							<td class="align-c"><i>11.1</i></td>
							<td class="align-l"><i>Số thuế tài nguyên phải nộp bằng USD đối với thanh toán bằng USD [27]=[26]x[21]</i></td>
							<td class="align-c"><i>[27]</i></td>
							<td class="align-c"><i>USD</i></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/></td>
						</tr>
						<tr>
							<td class="align-c"><i>11.2</i></td>
							<td class="align-l"><i>Số thuế tài nguyên phải nộp bằng VND đối với thanh toán bằng VND [28]=([26]-[27])x[22]</i></td>
							<td class="align-c"><i>[28]</i></td>
							<td class="align-c"><i>VND</i></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/></td>
						</tr>
						<tr>
							<td class="align-c"><i>-</i></td>
							<td class="align-l"><i>Số thuế tài nguyên bằng VND quy đổi sang USD [29]=[28]/[22]</i></td>
							<td class="align-c"><i>[29]</i></td>
							<td class="align-c"><i>USD</i></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/></td>
						</tr>
						<tr>
							<td class="align-c"><b>II</b></td>
							<td class="align-l" colspan="4"><b>Xác định nghĩa vụ thuế thu nhập doanh nghiệp</b></td>
						</tr>
						<tr>
							<td class="align-c">13</td>
							<td class="align-l">Tỷ lệ thuế TNDN tạm tính</td>
							<td class="align-c">[30]</td>
							<td class="align-c">%</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30)"/></td>
						</tr>
						<tr>
							<td class="align-c">14</td>
							<td class="align-l">Thu nhập khác liên quan trực tiếp đến hoạt động dầu khí</td>
							<td class="align-c">[31]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct31)"/></td>
						</tr>
						<tr>
							<td class="align-c">15</td>
							<td class="align-l">Thuế suất thuế TNDN hoạt động dầu khí</td>
							<td class="align-c">[32]</td>
							<td class="align-c">%</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32)"/></td>
						</tr>
						<tr>
							<td class="align-c">16</td>
							<td class="align-l">Số thuế TNDN tạm tính phải nộp [33]=[20]x[30]+[31]x[32]</td>
							<td class="align-c">[33]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct33)"/></td>
						</tr>
						<tr>
							<td class="align-c">17</td>
							<td class="align-l">Số thuế TNDN được miễn hoặc giảm (nếu có)</td>
							<td class="align-c">[34]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct34)"/></td>
						</tr>
						<tr>
							<td class="align-c">18</td>
							<td class="align-l">Số thuế TNDN tạm tính phải nộp sau khi miễn hoặc giảm (nếu có) [35]=[33]-[34]</td>
							<td class="align-c">[35]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct35)"/></td>
						</tr>
						<tr>
							<td class="align-c">19</td>
							<td class="align-l">Số thuế TNDN nộp thừa theo quyết toán kỳ trước chuyển sang (nếu có)</td>
							<td class="align-c">[36]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct36)"/></td>
						</tr>
						<tr>
							<td class="align-c">20</td>
							<td class="align-l">Số thuế TNDN phải nộp sau khi bù trừ với số thuế nộp thừa theo quyết toán kỳ trước [37]=[35]-[36]</td>
							<td class="align-c">[37]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct37)"/></td>
						</tr>
						<tr>
							<td class="align-c"><i>21.1</i></td>
							<td class="align-l"><i>Số thuế TNDN phải nộp bằng USD đối với thanh toán bằng USD [38]=[37]x[21]</i></td>
							<td class="align-c"><i>[38]</i></td>
							<td class="align-c"><i>USD</i></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct38)"/></td>
						</tr>
						<tr>
							<td class="align-c"><i>21.2</i></td>
							<td class="align-l"><i>Số thuế TNDN phải nộp bằng VND đối với thanh toán bằng VND [39]=([37]-[38])x[22]</i></td>
							<td class="align-c"><i>[39]</i></td>
							<td class="align-c"><i>VND</i></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct39)"/></td>
						</tr>
						<tr>
							<td class="align-c"/>
							<td class="align-l"><i>Số thuế TNDN bằng VND quy đổi sang USD [40]=[39]/[22]</i></td>
							<td class="align-c"><i>[40]</i></td>
							<td class="align-c"><i>USD</i></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40)"/></td>
						</tr>
				</table>
			</div>
		</div>
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>
					<xsl:call-template name="tkhaiFooter_TT89"/>
					<div>         <b><u><i>Ghi chú:</i></u></b></div>
					<div><i>        - Trường hợp một NNT khai thác đồng thời dầu thô, condensate và khí thiên nhiên thì kê khai thành từng tờ khai riêng biệt.</i></div>
					<div><i>        - Chỉ tiêu [25], Người nộp thuế khai số thuế tài nguyên nộp thừa theo quyết toán kỳ trước chuyển sang còn được bù trừ hoặc còn được hoàn.</i></div>
					<div><i>        - Chỉ tiêu [36], Người nộp thuế khai số thuế thu nhập doanh nghiệp nộp thừa theo quyết toán kỳ trước chuyển sang còn được bù trừ, hoặc còn được hoàn.</i></div>
					<div><i>        - USD: đô la Mỹ; VND: đồng Việt Nam.</i></div>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>