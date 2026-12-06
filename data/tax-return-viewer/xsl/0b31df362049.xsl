<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_01_TT89">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<xsl:param name="loaiTokhai"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td colspan="2" align="right">
					<div/>
					<div class="bieu_mau_div" style="width: 30%; float: right;">
						<div>Mẫu số: <b>
								<xsl:value-of select="$mauTBao"/>
							</b>
							 <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>
                           ) </span>
                            
						</div>
						<br/>
					</div>	
				</td>
			</tr>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
						<b>CỤC THUẾ </b><br/>
						 _______________<br/></div>
						 <div class="align-c">Số: <xsl:value-of select="$soTBao"/>/TB-TĐT
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					<i>Hà Nội, ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
				<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='Y'"><b>Về việc tiếp nhận <xsl:value-of select="$loaiTokhai"/></b>
						</xsl:if>
				<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='N'"><b>Về việc không tiếp nhận <xsl:value-of select="$loaiTokhai"/></b>
						</xsl:if>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
	
	
	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
		<xsl:variable name="ttinDaiLyThue" select="TBaoThueDTu/TBaoThue/TTinChung/DaiLyThue"/>
		<xsl:variable name="ttinCQT" select="TBaoThueDTu/TBaoThue/TTinChung/CQT"/>
		<xsl:variable name="NNhanTBaoThue" select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="tenHoSo_ChungTu" select="TBaoThueDTu/TBaoThue/NDungTBao/HoSoThue/CTietHoSoThue/tenHoSo_ChungTu"/>
		<xsl:variable name="loaiTokhai" select="'hồ sơ khai thuế điện tử'"/>

		<xsl:variable name="tenNNhan">
		    <xsl:choose>
		        <xsl:when test="$ndungTBao/loaiNNT = 'CN'">
		            <xsl:text>Ông/Bà </xsl:text>
		            <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/>
		        </xsl:when>
		        <xsl:otherwise>
		            <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/>
		        </xsl:otherwise>
		    </xsl:choose>
		</xsl:variable>

		<xsl:call-template name="tbaoHeader_01_TT89">
			<xsl:with-param name="mauTBao" select="'01/TB-TĐT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/>
			<xsl:with-param name="loaiTokhai" select="$loaiTokhai"/>
		</xsl:call-template>
		<br/>
		<div>Căn cứ quy định tại Luật Quản lý thuế ngày 10/12/2025;</div>
		<div>Căn cứ quy định tại Thông tư số 89/2026/TT-BTC ngày 30/6/2026 của Bộ trưởng Bộ Tài chính;</div>
		<div>Căn cứ <xsl:value-of select="$loaiTokhai"/> của <xsl:value-of select="$tenNNhan"/>
		<xsl:if test="$ttinDaiLyThue/tenDLT !=''">
			do <xsl:value-of select="$ttinDaiLyThue/tenDLT"/>
		</xsl:if>
		gửi đến <xsl:value-of select="$ttinCQT/tenCQT"/> đã được Hệ thống thông tin giải quyết thủ tục hành chính ghi nhận.</div>
		<div>Cơ quan thuế thông báo kết quả xử lý hồ sơ, chứng từ điện tử như sau:</div><br/>
		
		<div><b>1. Thông tin hồ sơ, chứng từ điện tử</b></div><br/>
		
		<table class="tkhai_table">
			<tr>
				<td class="align-c"><b>Tên hồ sơ/chứng từ</b></td>
				<td class="align-c"><xsl:value-of select="$tenHoSo_ChungTu"/></td>
				<td class="align-c"><b>Mẫu số</b></td>
				<td class="align-c"><xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/mauSo"/></td>
			</tr>
			<tr>
				<td class="align-c"><b>Loại hồ sơ/chứng từ</b></td>
				<td class="align-c">
					<xsl:if test="$ndungTBao/HoSoThue/CTietHoSoThue/loaiHoSo_ChungTu='C'">
						Chính thức
					</xsl:if>
					<xsl:if test="$ndungTBao/HoSoThue/CTietHoSoThue/loaiHoSo_ChungTu='B'">
						Bổ sung
					</xsl:if>
				</td>
				<td class="align-c"><b>Kỳ tính thuế</b></td>
				<td class="align-c"><xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/kyTinhThue"/></td>
			</tr>
			<tr>
				<td class="align-c"><b>Lần nộp</b></td>
				<td class="align-c"><xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/lanNop"/></td>
				<td class="align-c"><b>Kỳ hoàn/miễn/giảm thuế</b></td>
				<td class="align-c"><xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/kyHoan_Mien_Giam"/></td>
			</tr>
			<tr>
				<td class="align-c"><b>Thời điểm ghi nhận</b></td>
				<td class="align-c">
					<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayNopThucTe,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayNopThucTe,'mi')"/> phút ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayNopThucTe,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayNopThucTe,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayNopThucTe,'yyyy')"/>
				</td>
				<td class="align-c"><b>Mã hồ sơ TTHC</b></td>
				<td class="align-c"><xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/ma_HoSo"/></td>
			</tr>
			<tr>
				<td class="align-c"><b>Mã giao dịch điện tử</b></td>
				<td class="align-c"><xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/maGiaoDichDTu"/></td>
				<td class="align-c"><b>Hồ sơ khai thuế đồng thời là hồ sơ hoàn/miễn/giảm thuế</b></td>
				<td class="align-c">
					<xsl:if test="$ndungTBao/HoSoThue/CTietHoSoThue/hoSo_Hoan_mien_giam='false'">
						<input type="checkbox"/> 
					</xsl:if>
					<xsl:if test="$ndungTBao/HoSoThue/CTietHoSoThue/hoSo_Hoan_mien_giam='true'">
						<input type="checkbox" checked="true"/>
					</xsl:if>
				</td>
			</tr>
		</table><br/>
		
		<div><b>2. Kết quả xử lý</b></div><br/>
		
		<xsl:if test="$ndungTBao/trangThai='Y'">
		
			<div>
				Hồ sơ khai thuế điện tử của <xsl:value-of select="$tenNNhan"/>
				<xsl:if test="$ttinDaiLyThue/tenDLT !=''">
					do <xsl:value-of select="$ttinDaiLyThue/tenDLT"/>
				</xsl:if> đã được cơ quan thuế tiếp nhận giải quyết.</div>
			<div>Ngày tiếp nhận giải quyết: ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayChapNhan,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayChapNhan,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayChapNhan,'yyyy')"/></div>
			<xsl:if test="$ndungTBao/ngayHoanThanh != ''         and not($ndungTBao/HoSoThue/CTietHoSoThue/maToKhai = '900'             or $ndungTBao/HoSoThue/CTietHoSoThue/maToKhai = '1300')">
				<div>Ngày người nộp thuế hoàn thành thủ tục hành chính: ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoanThanh,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoanThanh,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHoanThanh,'yyyy')"/></div>
			</xsl:if>
			<xsl:if test="$ndungTBao/ngayHenKQ !=''">
				<div>Thời gian hẹn trả kết quả giải quyết: ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHenKQ,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHenKQ,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayHenKQ,'yyyy')"/></div>
			</xsl:if>
			
			<xsl:if test="$ndungTBao/HoSoThue/CTietHoSoThue/maToKhai ='900'">
				<div>Kết quả giải quyết hồ sơ được trả qua Hệ thống thông tin giải quyết thủ tục hành chính</div>
			</xsl:if>
			
			<xsl:if test="$ndungTBao/HoSoThue/CTietHoSoThue/maToKhai ='1300'">
				<div>Lưu ý: Trường hợp cơ quan thuế cần gửi văn bản đến cơ quan nhà nước có thẩm quyền để xác minh thông tin làm căn cứ tính thuế, khoản thu khác và thông báo nộp thuế, khoản thu khác thì thời hạn trả kết quả là 5 ngày làm việc kể từ ngày nhận được văn bản cung cấp thông tin do cơ quan nhà nước có thẩm quyền chuyển đến.</div>
			</xsl:if>
		
			<xsl:if test="$ndungTBao/IDKhoanNop/CTietIDKhoanNop/maDinhDanh !=''">
				<div>Thông tin mã định danh khoản phải nộp như sau:</div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c" width="120"><b>Mã định danh khoản phải nộp (ID)</b></td>
						<td class="align-c" width="120"><b>Số tiền thuế phải nộp</b></td>
						<td class="align-c" width="120"><b>Loại tiền</b></td>
						<td class="align-c" width="400"><b>Ghi chú</b></td>
					</tr>
					<xsl:for-each select="$ndungTBao/IDKhoanNop/CTietIDKhoanNop">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-l"><xsl:value-of select="maDinhDanh"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:formatNumber(soTienPNop)"/></td>
							<td class="align-c"><xsl:value-of select="tenLoaiTien"/></td>
							<td class="align-c">
								<xsl:if test="$ndungTBao/HoSoThue/CTietHoSoThue/loaiToKhai ='Bổ sung'">
									<xsl:if test="number(string(soTienPNop))&gt;0">Số thuế phải nộp tăng thêm do khai bổ sung</xsl:if>
									<xsl:if test="number(string(soTienPNop))&lt;0">Số thuế phải nộp được điều chỉnh giảm do khai bổ sung</xsl:if>
								</xsl:if>

							</td>
						</tr>

					</xsl:for-each>
				</table>	<br/>
			</xsl:if>
		</xsl:if>
		
		<xsl:if test="$ndungTBao/trangThai='N'">
			
			<div>Cơ quan thuế không tiếp nhận <xsl:value-of select="$loaiTokhai"/> của <xsl:value-of select="$tenNNhan"/>, cụ thể như sau:</div>
			
			<table class="tkhai_table">
				<tr>
					<td class="align-c"><b>STT</b></td>
					<td class="align-c"><b>Tên hồ sơ/chứng từ</b></td>
					<td class="align-c"><b>Mẫu số</b></td>
					<td class="align-c"><b>Thông tin có sai sót/Lý do không tiếp nhận</b></td>
					<td class="align-c"><b>Hướng dẫn xử lý</b></td>
					<td class="align-c"><b>Ghi chú</b></td>
				</tr>
				<xsl:for-each select="$ndungTBao/LyDo/CTietLyDo">
					<xsl:variable name="currentRows" select="position()"/>
					<tr>
						<td class="align-c"><xsl:value-of select="$currentRows"/></td>
						<td class="align-l"><xsl:value-of select="$tenHoSo_ChungTu"/></td>
						<td class="align-l"><xsl:value-of select="$ndungTBao/HoSoThue/CTietHoSoThue/mauSo"/></td>
						<td class="align-l"><xsl:value-of select="tenNhomLoi"/> (<xsl:value-of select="tenLoi"/>)</td>
						<td class="align-l"><xsl:value-of select="huongDanXuLy"/></td>
						<td class="align-l"><xsl:value-of select="ghiChu"/></td>
					</tr>

				</xsl:for-each>
			</table><br/>
			<div>Đề nghị <xsl:value-of select="$tenNNhan"/> điều chỉnh và gửi lại hồ sơ, chứng từ điện tử theo hướng dẫn nêu trên để được ghi nhận nghĩa vụ nộp 
			<xsl:value-of select="$loaiTokhai"/> theo quy định.</div>
		</xsl:if>
		
		<br/>
		<div>Nếu có vướng mắc, đề nghị truy cập hệ thống thông tin giải quyết thủ tục hành chính hoặc liên hệ với 
		<xsl:value-of select="$ttinCQT/tenCQT"/> để được hỗ trợ.</div>
		<div>Cơ quan thuế thông báo để <xsl:value-of select="$tenNNhan"/> được biết và thực hiện./.</div><br/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>