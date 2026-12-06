<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader-pluc03-132">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table class="ttinnnt_table">
					<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<b>PHỤ LỤC III</b>
					</td>
					</tr>
					<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<i>(Kèm theo Nghị định số 132/2020/NĐ-CP ngày 05 tháng 11 năm 2020 của Chính phủ)</i>
					</td>
					</tr>
					<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL1"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="3">
						<i>
							<xsl:value-of select="$ghiChuPL"/>
						</i>
					</td>
				</tr>
				<!-- 
				<tr>
					<td class="align-c" colspan="3">
						 Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>-->
				<tr>
				<td class="align-c" colspan="3">
						<b>[01] Kỳ tính thuế: Từ <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/> đến <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/></b>
					</td>
				</tr>
				<!--<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							[02] Lần đầu: [X] <b>[03] </b>Bổ sung: [&#32;]    lần thứ: [&#32;]
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							[02] Lần đầu: [&#32;] <b>[03] </b>Bổ sung: [X] lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>-->
				<tr>
					<td class="align-l">
						[01] Tên người nộp thuế:
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l">
						[02] Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						[03] Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						[04] Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<td colspan="2">
						[05] Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						[06] Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						[07] Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						[08] E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td class="align-l">
							[09] Tên đại lý thuế (nếu có): 
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td class="align-l">
							[10] Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td class="align-l">
							[09] Tên đại lý thuế (nếu có):
						</td>
					</tr>
					<tr>
						<td class="align-l">
							[10] Mã số thuế: </td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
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
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Nghị định số 132/2020/NĐ-CP ngày 05 tháng 11 năm 2020 của Chính phủ'"/>
		<xsl:variable name="ghiChuPL1" select="''"/>
		
	<!--start phu luc PL_GDLK2_03-->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_GDLK2-03">	
		<xsl:variable name="PL03_ND132" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_GDLK2-03"/>
			
		<xsl:call-template name="tkhaiHeader-pluc03-132">
		<xsl:with-param name="mauTKhai" select="'03'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'DANH MỤC CÁC THÔNG TIN, TÀI LIỆU CẦN CUNG CẤP TẠI HỒ SƠ TOÀN CẦU'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo Tờ khai quyết toán thuế thu nhập doanh nghiệp)'"/>
	  </xsl:call-template>
	  
	<div class="ndungtkhai_div">
	<div class="content">
		<div>Công ty báo cáo các thông tin, tài liệu đã chuẩn bị và lưu trữ theo quy định tại Mẫu số 03, như sau:</div>
		    <table class="tkhai_table">
							 <tr>
							   <td class="align-c"><b>STT</b></td>
							   <td class="align-c"><b>Tài liệu</b></td>
							   <td class="align-c"><b>Đã lập và lưu</b></td>
							   <td class="align-c"><b>Ghi chú</b></td>
							 </tr>
							
						<tr>
							 <td class="align-c">1</td>
							 <td>Cơ cấu tổ chức:</td>
							 <td class="align-c"/>
							 <td class="align-l"/>
						</tr>
						<tr>
							 <td class="align-c">1.1</td>
							 <td>Sơ đồ minh họa cơ cấu sở hữu; cơ cấu pháp lý của tập đoàn và vị trí địa lý của các công ty con thuộc tập đoàn đang hoạt động.</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_1.1/daLapVaLuu = 'true' or $PL03_ND132/Dong_1.1/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_1.1/ghiChu"/></td>
						</tr>
						
						<tr>
							 <td class="align-c">2</td>
							 <td>Thông tin về hoạt động kinh doanh của tập đoàn gồm:</td>
							 <td class="align-c"/>
							 <td class="align-l"/>
						</tr>
						<tr>
							 <td class="align-c">2.1</td>
							 <td>Các yếu tố chính và kênh quan trọng tạo lợi nhuận kinh doanh.</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_2.1/daLapVaLuu = 'true' or $PL03_ND132/Dong_2.1/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_2.1/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">2.2</td>
							 <td>Mô tả về chuỗi cung ứng của 05 sản phẩm và/hoặc dịch vụ lớn nhất của Tập đoàn tính theo doanh thu và bất kỳ hàng hóa và/hoặc dịch vụ nào chiếm hơn 5% doanh thu Tập đoàn, bao gồm thông tin về thị trường địa lý chính của các hàng hóa, dịch vụ này. Mô tả có thể dưới hình thức sơ đồ hoặc biểu đồ</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_2.2/daLapVaLuu = 'true' or $PL03_ND132/Dong_2.2/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_2.2/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">2.3</td>
							 <td>Danh sách và mô tả ngắn gọn các thỏa thuận dịch vụ trọng yếu giữa các thành viên của tập đoàn, không gồm các dịch vụ nghiên cứu phát triển (R$D), bao gồm mô tả năng lực của các trụ sở chính (cấp toàn cầu và cấp vùng) cung cấp các dịch vụ quan trọng và các chính sách giá chuyển nhượng để phân bổ chi phí dịch vụ và xác định giá phải trả cho các dịch vụ nội bộ tập đoàn. Tóm tắt và giải trình lý do chính trong trường hợp Tập đoàn tiến hành hoạt động mua sắm và quảng cáo, tiếp thị thông qua các trung tâm mua sắm và trung tâm tiếp thị tập trung.</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_2.3/daLapVaLuu = 'true' or $PL03_ND132/Dong_2.3/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_2.3/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">2.4</td>
							 <td>Mô tả các thị trường địa lý chính của các sản phẩm của tập đoàn nêu tại mục 2.2</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_2.4/daLapVaLuu = 'true' or $PL03_ND132/Dong_2.4/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_2.4/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">2.5</td>
							 <td>Mô tả bằng văn bản về phân tích chức năng đưa ra các đóng góp của trụ sở chính đối với các giá trị do các cơ sở kinh doanh bản địa trong tập đoàn tạo ra, ví dụ các chức năng trọng yếu được thực hiện, các rủi ro trọng yếu phải gánh chịu và các tài sản trọng yếu được sử dụng.</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_2.5/daLapVaLuu = 'true' or $PL03_ND132/Dong_2.5/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_2.5/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">2.6</td>
							 <td>Mô tả về các giao dịch tái cơ cấu kinh doanh trọng yếu, các hoạt động mua bán, sáp nhập phát sinh trong năm tài chính</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_2.6/daLapVaLuu = 'true' or $PL03_ND132/Dong_2.6/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_2.6/ghiChu"/></td>
						</tr>
						
						<tr>
							 <td class="align-c">3</td>
							 <td>Thông tin về tài sản vô hình (TSVH) của tập đoàn:</td>
							 <td class="align-c"/>
							 <td class="align-l"/>
						</tr>
						<tr>
							 <td class="align-c">3.1</td>
							 <td>Mô tả tổng quan về chiến lược chung của MNE với việc phát triển, sở hữu và khai thác TSVH, bao gồm vị trí của các cơ sở nghiên cứu phát triển (R$D) trụ sở chính và vị trí của nơi quản lý R$D</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_3.1/daLapVaLuu = 'true' or $PL03_ND132/Dong_3.1/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_3.1/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">3.2</td>
							 <td>Danh mục các TSVH hoặc nhóm các TSVH của tập đoàn có tác động trọng yếu đối với chính sách giá chuyển nhượng và các công ty sở hữu về mặt pháp lý đối với TSVH hoặc nhóm TSVH đó</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_3.2/daLapVaLuu = 'true' or $PL03_ND132/Dong_3.2/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_3.2/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">3.3</td>
							 <td>Danh sách các thỏa thuận quan trọng giữa các bên liên kết liên quan đến TSVH, thỏa thuận đóng góp chi phí, thỏa thuận dịch vụ nghiên cứu và các thỏa thuận cấp giấy phép, nhượng quyền</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_3.3/daLapVaLuu = 'true' or $PL03_ND132/Dong_3.3/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_3.3/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">3.4</td>
							 <td>Mô tả chung về các chính sách giá chuyển nhượng của tập đoàn đối với các hoạt động R$D và TSVH</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_3.4/daLapVaLuu = 'true' or $PL03_ND132/Dong_3.4/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_3.4/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">3.5</td>
							 <td>Mô tả chung về bất kỳ chuyển nhượng lợi ích quan trọng đối với TSVH giữa các bên liên kết trong năm tài chính liên quan, bao gồm thông tin các công ty con, các quốc gia tham gia chuyển nhượng và các khoản thanh toán liên quan</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_3.5/daLapVaLuu = 'true' or $PL03_ND132/Dong_3.5/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_3.5/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">4</td>
							 <td>Các hoạt động tài chính nội bộ tập đoàn:</td>
							 <td class="align-c"/>
							 <td class="align-l"/>
						</tr>
						<tr>
							 <td class="align-c">4.1</td>
							 <td>Mô tả chung về cơ chế phân bổ tài chính của tập đoàn, bao gồm các thỏa thuận tài chính, thỏa thuận cấp vốn quan trọng với các bên cho vay độc lập</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_4.1/daLapVaLuu = 'true' or $PL03_ND132/Dong_4.1/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_4.1/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">4.2</td>
							 <td>Thông tin xác định bất kỳ thành viên nào của tập đoàn cung cấp chức năng tài chính, vốn tập trung cho tập đoàn, bao gồm các quốc gia nơi thành lập công ty con và nơi đặt trụ sở điều hành thực tế của công ty con</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_4.2/daLapVaLuu = 'true' or $PL03_ND132/Dong_4.2/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_4.2/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">4.3</td>
							 <td>Mô tả chung về chính sách giá chuyển nhượng của tập đoàn đối với các thỏa thuận tài chính, cấp vốn giữa các bên liên kết</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_4.3/daLapVaLuu = 'true' or $PL03_ND132/Dong_4.3/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_4.3/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">5</td>
							 <td>Kết quả kinh doanh và nghĩa vụ thuế của tập đoàn:</td>
							 <td class="align-c"/>
							 <td class="align-l"/>
						</tr>
						<tr>
							 <td class="align-c">5.1</td>
							 <td>Báo cáo tài chính hợp nhất năm kê khai của tập đoàn và các báo cáo, cơ chế tài chính, quản lý nội bộ phục vụ mục đích tính thuế của tập đoàn; thuế suất áp dụng xác định nghĩa vụ thuế tương ứng lợi nhuận thu được từ hoạt động sản xuất kinh doanh của các bên liên kết có giao dịch liên kết với người nộp thuế</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_5.1/daLapVaLuu = 'true' or $PL03_ND132/Dong_5.1/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_5.1/ghiChu"/></td>
						</tr>
						<tr>
							 <td class="align-c">5.2</td>
							 <td>Danh sách mô tả ngắn gọn về các thỏa thuận trước về phương pháp xác định giá (APA) đơn phương và các chính sách thuế khác liên quan đến việc phân bổ thu nhập giữa các quốc gia</td>
							 <td class="align-c">[<xsl:if test="$PL03_ND132/Dong_5.2/daLapVaLuu = 'true' or $PL03_ND132/Dong_5.2/daLapVaLuu = '1'">x</xsl:if>]</td>
							 <td class="align-l"><xsl:value-of select="$PL03_ND132/Dong_5.2/ghiChu"/></td>
						</tr>
						
				   </table>
	</div>	
   </div>
	 <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  
<xsl:call-template name="tkhaiFooter">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table>
<br/><br/><br/>
</xsl:if>
	</xsl:template>		
</xsl:stylesheet>