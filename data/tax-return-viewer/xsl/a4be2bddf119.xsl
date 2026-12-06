<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/>
 <xsl:template name="tkhaiFooter_01TK_VSP_TT89">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="40%"/>
				<td width="10%"/>
				<td width="50%" class="align-c">
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td class="align-c">
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ<br/>LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td/>
				<td class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				</td>
			</tr>
			<tr>
				<td>
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td/>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<i>(Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td/>
				<td/>
				<td class="align-c"/>
			</tr>
			<tr>
				
				<td/>
				<td/>
				<td colspan="1" class="align-c">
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 89/2026/TT-BTC ngày 30/06/2026 của Bộ Tài chính'"/>
	<xsl:call-template name="tkhaiHeader_01LNCN_VSP_TT89">
		<xsl:with-param name="mauTKhai" select="'01/LNCN-VSP'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Liên doanh Việt - Nga Vietsovpetro)'"/>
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
						   <td class="align-c"><b>I</b></td>
						   <td><b>Tiền lãi dầu khí đối với dầu khí xuất bán (Lô 09.1)</b></td>
						   <td class="align-c"/>
						   <td class="align-c"/>
						   <td class="align-c"/>						   
						 </tr>
					<tr>
						<td class="align-c">1</td>
						<td>Sản lượng dầu, khí xuất bán</td>
						<td class="align-c">[29]</td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT29/ten_donvitinh)"/></td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT29/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>2</i></td>
						<td>Sản lượng dầu thô, condensate, khí thiên nhiên xuất bán quy đổi [30]=[29]/[31]</td>
						<td class="align-c">[30]</td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT30/ten_donvitinh)"/></td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT30/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Hệ số quy đổi</td>
						<td class="align-c">[31]</td>
					    <td class="align-c"><xsl:value-of select="($tkchinh/CT31/ten_donvitinh)"/></td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT31/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Giá bán</td>
						<td class="align-c">[32]</td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT32/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT32/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Doanh thu thực hiện [33]=[29]x[32]</td>
						<td class="align-c">[33]</td>
					    <td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct33)"/></td>
					</tr>
					<tr>
						<td class="align-c">6</td>
						<td>Thuế tài nguyên tạm tính phải nộp</td>
						<td class="align-c">[34]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct34)"/></td>
					</tr>
					<tr>
						<td class="align-c">7</td>
						<td>Thuế xuất khẩu/ Thuế đặc biệt tạm tính phải nộp</td>
						<td class="align-c">[35]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct35)"/></td>
					</tr>
					<tr>
						<td class="align-c">8</td>
						<td>Số phụ thu tạm tính phải nộp</td>
						<td class="align-c">[36]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct36)"/></td>
					</tr>
					<tr>
						<td class="align-c">9</td>
						<td>Các loại thuế khác (nếu có)</td>
						<td class="align-c">[37]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct37)"/></td>
					</tr>
					<tr>
						<td class="align-c">10</td>
						<td>Chi phí để lại theo kế hoạch</td>
						<td class="align-c">[38]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct38)"/></td>
					</tr>
					<tr>
						<td class="align-c">11</td>
						<td>Lợi nhuận trước thuế [39]=[33]-[34]-[35]-[36]-[37]-[38]</td>
						<td class="align-c">[39]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct39)"/></td>
					</tr>
					<tr>
						<td class="align-c">12</td>
						<td>Thuế suất thuế TNDN</td>
						<td class="align-c">[40]</td>
						<td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40)"/></td>
					</tr>
					<tr>
						<td class="align-c">13</td>
						<td>Thuế TNDN tạm tính [41] = [39]x[40]</td>
						<td class="align-c">[41]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct41)"/></td>
					</tr>
					<tr>
						<td class="align-c">14</td>
						<td>Lợi nhuận sau thuế [42]=[39]-[41]</td>
						<td class="align-c">[42]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct42)"/></td>
					</tr>
					<tr>
						<td class="align-c">15</td>
						<td>Tỷ lệ chia cho nước chủ nhà</td>
						<td class="align-c">[43]</td>
						<td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct43)"/></td>
					</tr>
					<tr>
						<td class="align-c">16</td>
						<td>Tiền lãi dầu, khí được chia của nước chủ nhà [44]=[42]x[43]</td>
						<td class="align-c">[44]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct44)"/></td>
					</tr>
					<tr>
						<td class="align-c">17</td>
						<td>Thu nhập khác/các khoản chia khác của nước chủ nhà </td>
						<td class="align-c">[45]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct45)"/></td>
					</tr>
					<tr>
						<td class="align-c">18</td>
						<td>Tỷ lệ (%) nộp ngân sách</td>
						<td class="align-c">[46]</td>
						<td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct46)"/></td>
					</tr>
					<tr>
						<td class="align-c">19</td>
						<td>Tỷ lệ (%) để lại Công ty mẹ - PVN</td>
						<td class="align-c">[47]</td>
						<td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct47)"/></td>
					</tr>
					<tr>
						<td class="align-c">20</td>
						<td>Số tiền tạm tính nộp trực tiếp vào ngân sách [48]=[44]x[46]+[45]</td>
						<td class="align-c">[48]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct48)"/></td>
					</tr>
					<tr>
						<td class="align-c">21</td>
						<td>Số tiền nộp về Công ty mẹ - PVN [49] = [44] x [47]</td>
						<td class="align-c">[49]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct49)"/></td>
					</tr>
					<tr>
						<td class="align-c">22</td>
						<td>Số tiền lãi dầu, khí nộp thừa theo quyết toán kỳ trước chuyển sang (nếu có)</td>
						<td class="align-c">[50]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct50)"/></td>
					</tr>
					<tr>
						<td class="align-c">23</td>
						<td>Số tiền lãi dầu, khí sau khi bù trừ với số thuế nộp thừa theo quyết toán kỳ trước [51]=[48]-[50]</td>
						<td class="align-c">[51]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct51)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>23.1</i></td>
						<td><i>Số tiền tạm tính bằng USD đối với thanh toán bằng USD [52]=[51]x[55]</i></td>
						<td class="align-c"><i>[52]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct52)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>23.2</i></td>
						<td><i>Số tiền tạm tính bằng VND đối với thanh toán bằng VND [53]=([51]-[52])x[56] </i></td>
						<td class="align-c"><i>[53]</i></td>
						<td class="align-c"><i>VND</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct53)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>-</i></td>
						<td><i>Số tiền tạm tính bằng VND  quy đổi sang USD [54]=[53]/[56]</i></td>
						<td class="align-c"><i>[54]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct54)"/></i></td>
					</tr>
					<tr>
						<td class="align-c">24</td>
						<td>Tỷ lệ thanh toán bằng USD</td>
						<td class="align-c">[55]</td>
						<td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct55)"/></td>
					</tr>
					<tr>
						<td class="align-c">25</td>
						<td>Tỷ giá khai thuế quy đổi</td>
						<td class="align-c">[56]</td>
						<td class="align-c">VND/USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct56)"/></td>
					</tr>
					<tr>
						   <td class="align-c"><b>II</b></td>
						   <td><b>Tiền lãi dầu khí đối với tiền kết dư (Lô 09.1)</b></td>
						   <td class="align-c"/>
						   <td class="align-c"/>
						   <td class="align-c"/>						   
						 </tr>
					<tr>
						<td class="align-c">1</td>
						<td>Số tiền kết dư của phần dầu, condensate, khí để lại</td>
						<td class="align-c">[57]</td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct57)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>1.1</i></td>
						<td><i>Tiền kết dư phần dầu, condensate, khí để lại theo giá kế hoạch không sử dụng hết</i></td>
						<td class="align-c"><i>[58]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct58)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>1.2</i></td>
						<td><i>Tiền kết dư phần chênh lệch giá dầu khí thực tế cao hơn giá kế hoạch</i></td>
						<td class="align-c"><i>[59]</i></td>
						<td class="align-c"><i>VND</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct59)"/></i></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Số phụ thu tạm tính phải nộp</td>
						<td class="align-c">[60]</td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct60)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Thuế TNDN tạm tính </td>
						<td class="align-c">[61]</td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct61)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Lợi nhuận sau thuế [62]=[57]-[60]-[61]</td>
						<td class="align-c">[62]</td>
						<td class="align-c">USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct62)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Tỷ lệ chia cho nước chủ nhà</td>
						<td class="align-c">[63]</td>
					    <td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct63)"/></td>
					</tr>
					<tr>
						<td class="align-c">6</td>
						<td>Tiền lãi dầu, khí được chia của nước chủ nhà [64]=[62]x[63]</td>
						<td class="align-c">[64]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct64)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>6.1</i></td>
						<td><i>Tỷ lệ (%) để lại Công ty mẹ - PVN</i></td>
						<td class="align-c"><i>[65]</i></td>
						<td class="align-c"><i>%</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct65)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>6.2</i></td>
						<td><i>Tỷ lệ (%) nộp ngân sách</i></td>
						<td class="align-c"><i>[66]</i></td>
						<td class="align-c"><i>%</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct66)"/></i></td>
					</tr>
					<tr>
						<td class="align-c">7</td>
						<td>Số tiền tạm tính nộp về Công ty mẹ - PVN [67] = [64] x [65]</td>
						<td class="align-c">[67]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct67)"/></td>
					</tr>
					<tr>
						<td class="align-c">8</td>
						<td>Số tiền tạm tính nộp trực tiếp vào ngân sách [68] = [64] x [66]</td>
						<td class="align-c">[68]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct68)"/></td>
					</tr>
					<tr>
						   <td class="align-c"><b>III</b></td>
						   <td><b>Tiền lãi dầu khí từ hoạt động dầu khí tại các Lô khác</b></td>
						   <td class="align-c"/>
						   <td class="align-c"/>
						   <td class="align-c"/>						   
						 </tr>
					<tr>
						<td class="align-c">1</td>
						<td>Tổng sản lượng dầu khí xuất bán (phần của Liên doanh Vietsovpetro)</td>
						<td class="align-c">[69]</td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT69/ten_donvitinh)"/></td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT69/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>2</i></td>
						<td>Giá bán</td>
						<td class="align-c">[70]</td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT70/ten_donvitinh)"/></td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT70/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Doanh thu [71]=[69]x[70]</td>
						<td class="align-c">[71]</td>
					    <td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct71)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Các loại thuế và khoản thu phải nộp</td>
						<td class="align-c">[72]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct72)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Chi phí thu hồi</td>
						<td class="align-c">[73]</td>
					    <td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct73)"/></td>
					</tr>
					<tr>
						<td class="align-c">6</td>
						<td>Chi phí được trừ khác </td>
						<td class="align-c">[74]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct74)"/></td>
					</tr>
					<tr>
						<td class="align-c">7</td>
						<td>Lợi nhuận trước thuế [75] = [71]-[72]-[73]-[74]</td>
						<td class="align-c">[75]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct75)"/></td>
					</tr>
					<tr>
						<td class="align-c">8</td>
						<td>Thuế TNDN phải nộp </td>
						<td class="align-c">[76]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct76)"/></td>
					</tr>
					<tr>
						<td class="align-c">9</td>
						<td>Lợi nhuận sau thuế của Liên doanh</td>
						<td class="align-c">[77]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct77)"/></td>
					</tr>
					<tr>
						<td class="align-c">10</td>
						<td>Trích quỹ</td>
						<td class="align-c">[78]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct78)"/></td>
					</tr>
					<tr>
						<td class="align-c">11</td>
						<td>Lợi nhuận sau trích quỹ</td>
						<td class="align-c">[79]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct79)"/></td>
					</tr>
					<tr>
						<td class="align-c">12</td>
						<td>Lãi dầu khí chia cho phía Việt Nam tạm tính</td>
						<td class="align-c">[80]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct80)"/></td>
					</tr>
					<tr>
						<td class="align-c">13</td>
						<td>Số tiền lãi dầu khí nộp thừa theo quyết toán kỳ trước chuyển sang</td>
						<td class="align-c">[81]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct81)"/></td>
					</tr>
					<tr>
						<td class="align-c">14</td>
						<td>Số tiền lãi dầu khí sau khi bù trừ với số  nộp thừa theo quyết toán kỳ trước [82]=[80]-[81]</td>
						<td class="align-c">[82]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct82)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>14.1</i></td>
						<td><i>Số tiền tạm tính bằng USD đối với thanh toán bằng USD </i></td>
						<td class="align-c"><i>[83]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct83)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>14.2</i></td>
						<td><i>Số tiền tạm tính bằng VND đối với thanh toán bằng VND</i></td>
						<td class="align-c"><i>[84]</i></td>
						<td class="align-c"><i>VND</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct84)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>-</i></td>
						<td><i>Số tiền tạm tính bằng VND quy đổi sang đồng USD [85]=[84]/[86]</i></td>
						<td class="align-c"><i>[85]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct85)"/></i></td>
					</tr>
					<tr>
						<td class="align-c">15</td>
						<td>Tỷ giá khai thuế quy đổi</td>
						<td class="align-c">[86]</td>
						<td class="align-c">VND/USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct86)"/></td>
					</tr>
				</table>
					<xsl:call-template name="tkhaiFooter_01TK_VSP_TT89"/>
					<br/>
				<div><b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>- Trường hợp Liên doanh Việt-Nga Vietsovpetro khai thác đồng thời dầu thô, condensate và khí thiên nhiênn thì kê khai thành từng tờ khai riêng biệt.</i></div>
				<div><i>- Chỉ tiêu [50], [81]: Người nộp thuế khai số tiền LNCN còn được bù trừ hoặc còn được hoàn.</i></div>
				<div><i>- Trường hợp Liên doanh VSP kê khai tiền lãi dầu khí đối với dầu khí xuất bán tại Lô 09.1/tiền lãi dầu khí đối với tiền kết dư thì Liên doanh kê khai chỉ tiêu [18], [19],[20], [21].</i></div>
				<div><i>- Trường hợp Liên doanh VSP kê khai tiền lãi dầu khí từ hoạt động dầu khí tại các lô khác thì Liên doanh kê khai chỉ tiêu [22], [23], [24], [25].</i></div>
				<div><i>- USD: đồng đô la Mỹ; VND: đồng Việt Nam.</i></div>
				<table style="page-break-inside: avoid;">
					<tr>
						<td>
							<div id="sigDiv"/>
						</td>
					</tr>
				</table>

			</div>

		</div>
	</xsl:template>		
</xsl:stylesheet>